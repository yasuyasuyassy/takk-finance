begin;
create table if not exists public.finance_snapshots (
 user_id uuid primary key references auth.users(id) on delete cascade,
 payload jsonb not null,
 updated_at timestamptz not null default now()
);
alter table public.finance_snapshots enable row level security;
revoke all on public.finance_snapshots from anon;
grant select, insert, update, delete on public.finance_snapshots to authenticated;
drop policy if exists finance_owner on public.finance_snapshots;
create policy finance_owner on public.finance_snapshots for all to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
commit;
