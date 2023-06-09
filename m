From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lemmy 0.17.3 crashes with "Couldn't run DB Migrations"
Date: Fri, 09 Jun 2023 20:48:54 +0000
Message-ID: <236890.c1585110846@nixpkgs.nixlore.dev>
In-Reply-To: <236890@nixpkgs.nixlore.dev>
References: <236890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236890#issuecomment-1585110846
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marcusramberg When restarting the lemmy service, the logs of postgresql are:
```
Jun 09 23:46:10 matej70 postgres[61791]: [61791] ERROR:  permission denied: "RI_ConstraintTrigger_a_16639" is a system trigger
Jun 09 23:46:10 matej70 postgres[61791]: [61791] STATEMENT:  -- Remove the comment.read column, and create a new comment_reply table,
Jun 09 23:46:10 matej70 postgres[61791]:         -- similar to the person_mention table.
Jun 09 23:46:10 matej70 postgres[61791]:         --
Jun 09 23:46:10 matej70 postgres[61791]:         -- This is necessary because self-joins using ltrees would be too tough with SQL views
Jun 09 23:46:10 matej70 postgres[61791]:         --
Jun 09 23:46:10 matej70 postgres[61791]:         -- Every comment should have a row here, because all comments have a recipient,
Jun 09 23:46:10 matej70 postgres[61791]:         -- either the post creator, or the parent commenter.
Jun 09 23:46:10 matej70 postgres[61791]:         create table comment_reply(
Jun 09 23:46:10 matej70 postgres[61791]:           id serial primary key,
Jun 09 23:46:10 matej70 postgres[61791]:           recipient_id int references person on update cascade on delete cascade not null,
Jun 09 23:46:10 matej70 postgres[61791]:           comment_id int references comment on update cascade on delete cascade not null,
Jun 09 23:46:10 matej70 postgres[61791]:           read boolean default false not null,
Jun 09 23:46:10 matej70 postgres[61791]:           published timestamp not null default now(),
Jun 09 23:46:10 matej70 postgres[61791]:           unique(recipient_id, comment_id)
Jun 09 23:46:10 matej70 postgres[61791]:         );
Jun 09 23:46:10 matej70 postgres[61791]:
Jun 09 23:46:10 matej70 postgres[61791]:         -- Ones where parent_id is null, use the post creator recipient
Jun 09 23:46:10 matej70 postgres[61791]:         insert into comment_reply (recipient_id, comment_id, read)
Jun 09 23:46:10 matej70 postgres[61791]:         select p.creator_id, c.id, c.read from comment c
Jun 09 23:46:10 matej70 postgres[61791]:         inner join post p on c.post_id = p.id
Jun 09 23:46:10 matej70 postgres[61791]:         where c.parent_id is null;
Jun 09 23:46:10 matej70 postgres[61791]:
Jun 09 23:46:10 matej70 postgres[61791]:         --  Ones where there is a parent_id, self join to comment to get the parent comment creator
Jun 09 23:46:10 matej70 postgres[61791]:         insert into comment_reply (recipient_id, comment_id, read)
Jun 09 23:46:10 matej70 postgres[61791]:         select c2.creator_id, c.id, c.read from comment c
Jun 09 23:46:10 matej70 postgres[61791]:         inner join comment c2 on c.parent_id = c2.id;
Jun 09 23:46:10 matej70 postgres[61791]:
Jun 09 23:46:10 matej70 postgres[61791]:         -- Drop comment_alias view
Jun 09 23:46:10 matej70 postgres[61791]:         drop view comment_alias_1;
Jun 09 23:46:10 matej70 postgres[61791]:
Jun 09 23:46:10 matej70 postgres[61791]:         alter table comment drop column read;
Jun 09 23:46:10 matej70 postgres[61791]:
Jun 09 23:46:10 matej70 postgres[61791]:         create extension ltree;
Jun 09 23:46:10 matej70 postgres[61791]:
Jun 09 23:46:10 matej70 postgres[61791]:         alter table comment add column path ltree not null default '0';
Jun 09 23:46:10 matej70 postgres[61791]:         alter table comment_aggregates add column child_count integer not null default 0;
Jun 09 23:46:10 matej70 postgres[61791]:
Jun 09 23:46:10 matej70 postgres[61791]:         -- The ltree path column should be the comment_id parent paths, separated by dots.
Jun 09 23:46:10 matej70 postgres[61791]:         -- Stackoverflow: building an ltree from a parent_id hierarchical tree:
Jun 09 23:46:10 matej70 postgres[61791]:         -- https://stackoverflow.com/a/1144848/1655478
Jun 09 23:46:10 matej70 postgres[61791]:
Jun 09 23:46:10 matej70 postgres[61791]:         create temporary table comment_temp as
Jun 09 23:46:10 matej70 postgres[61791]:         WITH RECURSIVE q AS (
Jun 09 23:46:10 matej70 postgres[61791]:                 SELECT  h, 1 AS level, ARRAY[id] AS breadcrumb
Jun 09 23:46:10 matej70 postgres[61791]:                 FROM    comment h
Jun 09 23:46:10 matej70 postgres[61791]:                 WHERE   parent_id is null
Jun 09 23:46:10 matej70 postgres[61791]:                 UNION ALL
Jun 09 23:46:10 matej70 postgres[61791]:                 SELECT  hi, q.level + 1 AS level, breadcrumb || id
Jun 09 23:46:10 matej70 postgres[61791]:                 FROM    q
Jun 09 23:46:10 matej70 postgres[61791]:                 JOIN    comment hi
Jun 09 23:46:10 matej70 postgres[61791]:                 ON      hi.parent_id = (q.h).id
Jun 09 23:46:10 matej70 postgres[61791]:         )
Jun 09 23:46:10 matej70 postgres[61791]:         SELECT  (q.h).id,
Jun 09 23:46:10 matej70 postgres[61791]:                 (q.h).parent_id,
Jun 09 23:46:10 matej70 postgres[61791]:                 level,
Jun 09 23:46:10 matej70 postgres[61791]:                 breadcrumb::VARCHAR AS path,
Jun 09 23:46:10 matej70 postgres[61791]:                 text2ltree('0.' || array_to_string(breadcrumb, '.')) as ltree_path
Jun 09 23:46:10 matej70 postgres[61791]:         FROM    q
Jun 09 23:46:10 matej70 postgres[61791]:         ORDER BY
Jun 09 23:46:10 matej70 postgres[61791]:                 breadcrumb;
Jun 09 23:46:10 matej70 postgres[61791]:
Jun 09 23:46:10 matej70 postgres[61791]:         -- Remove indexes and foreign key constraints, and disable triggers for faster updates
Jun 09 23:46:10 matej70 postgres[61791]:         alter table comment disable trigger all;
Jun 09 23:46:10 matej70 postgres[61791]:
Jun 09 23:46:10 matej70 postgres[61791]:         alter table comment drop constraint if exists comment_creator_id_fkey;
Jun 09 23:46:10 matej70 postgres[61791]:         alter table comment drop constraint if exists comment_parent_id_fkey;
Jun 09 23:46:10 matej70 postgres[61791]:         alter table comment drop constraint if exists comment_post_id_fkey;
Jun 09 23:46:10 matej70 postgres[61791]:         alter table comment drop constraint if exists idx_comment_ap_id;
Jun 09 23:46:10 matej70 postgres[61791]:
Jun 09 23:46:10 matej70 postgres[61791]:         drop index if exists idx_comment_creator;
Jun 09 23:46:10 matej70 postgres[61791]:         drop index if exists idx_comment_parent;
Jun 09 23:46:10 matej70 postgres[61791]:         drop index if exists idx_comment_post;
Jun 09 23:46:10 matej70 postgres[61791]:         drop index if exists idx_comment_published;
Jun 09 23:46:10 matej70 postgres[61791]:
Jun 09 23:46:10 matej70 postgres[61791]:         -- Add the ltree column
Jun 09 23:46:10 matej70 postgres[61791]:         update comment c
Jun 09 23:46:10 matej70 postgres[61791]:         set path = ct.ltree_path
Jun 09 23:46:10 matej70 postgres[61791]:         from comment_temp ct
Jun 09 23:46:10 matej70 postgres[61791]:         where c.id = ct.id;
Jun 09 23:46:10 matej70 postgres[61791]:
Jun 09 23:46:10 matej70 postgres[61791]:         -- Update the child counts
Jun 09 23:46:10 matej70 postgres[61791]:         update comment_aggregates ca set child_count = c2.child_count
Jun 09 23:46:10 matej70 postgres[61791]:         from (
Jun 09 23:46:10 matej70 postgres[61791]:           select c.id, c.path, count(c2.id) as child_count from comment c
Jun 09 23:46:10 matej70 postgres[61791]:           left join comment c2 on c2.path <@ c.path and c2.path != c.path
Jun 09 23:46:10 matej70 postgres[61791]:           group by c.id
Jun 09 23:46:10 matej70 postgres[61791]:         ) as c2
Jun 09 23:46:10 matej70 postgres[61791]:         where ca.comment_id = c2.id;
Jun 09 23:46:10 matej70 postgres[61791]:
Jun 09 23:46:10 matej70 postgres[61791]:         -- Delete comments at a depth of > 150, otherwise the index creation below will fail
Jun 09 23:46:10 matej70 postgres[61791]:         delete from comment where nlevel(path) > 150;
Jun 09 23:46:10 matej70 postgres[61791]:
Jun 09 23:46:10 matej70 postgres[61791]:         -- Delete from comment where there is a missing post
Jun 09 23:46:10 matej70 postgres[61791]:         delete from comment c where not exists (
Jun 09 23:46:10 matej70 postgres[61791]:           select from post p where p.id = c.post_id
Jun 09 23:46:10 matej70 postgres[61791]:         );
Jun 09 23:46:10 matej70 postgres[61791]:
Jun 09 23:46:10 matej70 postgres[61791]:         -- Delete from comment where there is a missing creator_id
Jun 09 23:46:10 matej70 postgres[61791]:         delete from comment c where not exists (
Jun 09 23:46:10 matej70 postgres[61791]:           select from person p where p.id = c.creator_id
Jun 09 23:46:10 matej70 postgres[61791]:         );
Jun 09 23:46:10 matej70 postgres[61791]:
Jun 09 23:46:10 matej70 postgres[61791]:         -- Re-enable old constraints and indexes
Jun 09 23:46:10 matej70 postgres[61791]:         alter table comment add constraint "comment_creator_id_fkey" FOREIGN KEY (creator_id) REFERENCES person(id) ON UPDATE CASCADE ON DELETE CASCADE;
Jun 09 23:46:10 matej70 postgres[61791]:         alter table comment add constraint "comment_post_id_fkey" FOREIGN KEY (post_id) REFERENCES post(id) ON UPDATE CASCADE ON DELETE CASCADE;
Jun 09 23:46:10 matej70 postgres[61791]:         alter table comment add constraint "idx_comment_ap_id" unique (ap_id);
Jun 09 23:46:10 matej70 postgres[61791]:
Jun 09 23:46:10 matej70 postgres[61791]:         create index idx_comment_creator on comment (creator_id);
Jun 09 23:46:10 matej70 postgres[61791]:         create index idx_comment_post on comment (post_id);
Jun 09 23:46:10 matej70 postgres[61791]:         create index idx_comment_published on comment (published desc);
Jun 09 23:46:10 matej70 postgres[61791]:
Jun 09 23:46:10 matej70 postgres[61791]:         -- Create the index
Jun 09 23:46:10 matej70 postgres[61791]:         create index idx_path_gist on comment using gist (path);
Jun 09 23:46:10 matej70 postgres[61791]:
Jun 09 23:46:10 matej70 postgres[61791]:         -- Drop the parent_id column
Jun 09 23:46:10 matej70 postgres[61791]:         alter table comment drop column parent_id cascade;
Jun 09 23:46:10 matej70 postgres[61791]:
Jun 09 23:46:10 matej70 postgres[61791]:         alter table comment enable trigger all;
Jun 09 23:46:10 matej70 postgres[61791]:
```
