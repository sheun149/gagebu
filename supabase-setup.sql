-- 우리집 가계부 · 남편과 공유 (Supabase SQL Editor에 붙여넣고 RUN, 한 번만)
create table if not exists public.gagebu_entries (
  id text primary key,
  room text not null default '우리집',
  d date not null,
  title text default '',
  main text default '',
  sub text default '',
  amount numeric not null default 0,
  kind text not null default '지출',
  fixed smallint default 0,
  essential smallint default 0,
  author text default '아내',
  memo text default '',
  deleted boolean default false,
  updated_at timestamptz not null default now()
);
create index if not exists gagebu_entries_room_idx on public.gagebu_entries (room, d desc);
alter table public.gagebu_entries enable row level security;
drop policy if exists gagebu_entries_all on public.gagebu_entries;
create policy gagebu_entries_all on public.gagebu_entries
  for all using (true) with check (true);
grant usage on schema public to anon, authenticated;
grant all on table public.gagebu_entries to anon, authenticated;
