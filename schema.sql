-- Employees
create table if not exists employees (
  id uuid default gen_random_uuid() primary key,
  name text,
  email text,
  role text,
  department text,
  created_at timestamp default now()
);

-- Tasks
create table if not exists tasks (
  id uuid default gen_random_uuid() primary key,
  title text,
  description text,
  assigned_to uuid references employees(id),
  status text default 'pending',
  priority text default 'medium',
  due_date date,
  created_at timestamp default now()
);

-- Attendance
create table if not exists attendance (
  id uuid default gen_random_uuid() primary key,
  employee_id uuid references employees(id),
  date date default current_date,
  clock_in timestamp,
  clock_out timestamp,
  total_hours float,
  status text, -- present, late, absent, half_day, on_leave
  marked_by_hr boolean default true
);

-- Leaves
create table if not exists leaves (
  id uuid default gen_random_uuid() primary key,
  employee_id uuid references employees(id),
  from_date date,
  to_date date,
  reason text,
  status text default 'pending' -- pending, approved, rejected
);

-- DISABLE ROW LEVEL SECURITY (RLS) FOR DEVELOPMENT
-- This allows your frontend to read and write to the database without authentication errors
alter table employees disable row level security;
alter table tasks disable row level security;
alter table attendance disable row level security;
alter table leaves disable row level security;
