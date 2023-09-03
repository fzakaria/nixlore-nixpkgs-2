From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add ensureRoles option to ensureUsers
Date: Sun, 03 Sep 2023 13:52:53 +0000
Message-ID: <252071.c1704312602@nixpkgs.nixlore.dev>
In-Reply-To: <252071@nixpkgs.nixlore.dev>
References: <252071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252071#issuecomment-1704312602
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What if I rename `ensureUsers` to `ensureRoles`
> 
> We should stick to upstream terminology, so I'd be in favor of such a change.
> 

:+1: 

> > and change the new `ensureRoles` to `memberOf` or something similar?
> 
> When I scanned the docs for this feature, there wasn't a term that jumped out, to name this relation, but I'm sure they've named it somewhere. Ideally we use a name they already use, even if the name isn't documented (and not terrible, because then they might change it or document it differently later). Maybe it shows in postgres' internal schema; something like `pg_roles` or whatever the table is named.
> 

Postgres uses `pg_group` internally (irrelevant rows removed):

```
postgres=> SELECT * FROM pg_catalog.pg_roles;
          rolname          | rolsuper | rolinherit | rolcreaterole | rolcreatedb | rolcanlogin | rolreplication | rolconnlimit | rolpassword | rolvaliduntil | rolbypassrls | rolconfig |  oid
---------------------------+----------+------------+---------------+-------------+-------------+----------------+--------------+-------------+---------------+--------------+-----------+--------
 pg_read_all_data          | f        | t          | f             | f           | f           | f              |           -1 | ********    |               | f            |           |   6181
 backup                    | f        | t          | f             | f           | t           | f              |           -1 | ********    |               | f            |           | 162320

postgres=> SELECT * FROM pg_catalog.pg_group;
          groname          | grosysid | grolist
---------------------------+----------+----------
 pg_read_all_data          |     6181 | {162320}

postgres=> SELECT * FROM pg_catalog.pg_roles WHERE oid=162320;
 rolname | rolsuper | rolinherit | rolcreaterole | rolcreatedb | rolcanlogin | rolreplication | rolconnlimit | rolpassword | rolvaliduntil | rolbypassrls | rolconfig |  oid
---------+----------+------------+---------------+-------------+-------------+----------------+--------------+-------------+---------------+--------------+-----------+--------
 backup  | f        | t          | f             | f           | t           | f              |           -1 | ********    |               | f            |           | 162320
```

Looking at https://www.postgresql.org/docs/current/role-membership.html, there's "role membership", "group role", and "member roles". Some options:

```nix
    services.postgresql.ensureRoles = [ # Changed from ensureUsers
      { name = "backup"; ensureRoles = [ "pg_read_all_data" ]; }
      { name = "backup"; memberOf = [ "pg_read_all_data" ]; }
      { name = "backup"; memberships = [ "pg_read_all_data" ]; }
      { name = "backup"; groups = [ "pg_read_all_data" ]; }
      { name = "backup"; ensureGroups = [ "pg_read_all_data" ]; }
      { name = "backup"; additionalRoles = [ "pg_read_all_data" ]; }
      { name = "backup"; ensureAdditionalRoles = [ "pg_read_all_data" ]; }
    ];
```

> > we (NixOS) explicitly create a database (e.g. `nixos`) and store current state there. Then at activation-time, we simply compare against that. That's probably outside the scope of this PR though.
> 
> Yeah, I think it should look like that, although we could possibly improve it by taking it in either of two directions:
> 
>     * Use a file so that we can work towards a reusable framework for managing the state that is needed for declarative removals - reusable outside the context of postgres. We'd have infrastructure for doing similar things with any other kind of service, including things like NixOS mutable users (already implemented correctly - probably not worth refactoring, but I'm sure we can still apply the framework to other areas that aren't database servers).
> 
>     * Turn this into a postgres admin tool that is reusable outside the context of NixOS, and can be applied to any database; not just a local one. This also helps NixOS, for example when users need to scale their service and move the database out of the app server into a different server or managed db. Ideally this tool already exists and we just translate/automate it in NixOS.

All definitely outside the scope of this PR, but both options are worth looking into.
