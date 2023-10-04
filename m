From: "dbaynard" <dbaynard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pg_selfupdate doesn't build with postgresql-16 on macos
Date: Wed, 04 Oct 2023 22:19:56 +0000
Message-ID: <257827.c1747727154@nixpkgs.nixlore.dev>
In-Reply-To: <257827@nixpkgs.nixlore.dev>
References: <257827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257827#issuecomment-1747727154
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah: the inner quotes around `.so` in my expression causes issues, I think.

```
error: builder for '/nix/store/f2j6b2w6fzr1c1z73cxj0f5fw34f26cv-pg_ed25519-0.2.drv' failed with exit code 2;
       last 10 log lines:
       >       _pg_sign in pg_ed25519.o
       >   "_VARDATA_ANY", referenced from:
       >       _pg_sign in pg_ed25519.o
       >       _pg_verify in pg_ed25519.o
       >   "_VARSIZE_ANY_EXHDR", referenced from:
       >       _pg_sign in pg_ed25519.o
       >       _pg_verify in pg_ed25519.o
       > ld: symbol(s) not found for architecture arm64
       > clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
       > make: *** [/nix/store/aag1jq1gyll5sn9agi29jlw1pm607szv-postgresql-16.0/lib/pgxs/src/makefiles/../../src/Makefile.shlib:278: pg_ed25519".so"] Error 1
       For full logs, run 'nix log /nix/store/f2j6b2w6fzr1c1z73cxj0f5fw34f26cv-pg_ed25519-0.2.drv'.
```

However, this change does fix many builds, including `postgis`. I've added an extra file to https://gist.github.com/dbaynard/4af11b18b78573fe71eaf3921160548b with the success and failures.

| extension           |  15   |   16   |
|---------------------|:-----:|:------:|
| apache_datasketches | Built | Failed |
| jsonb_deep_sum      | Built | Built  |
| periods             | Built | Built  |
| pg_auto_failover    | Built | Failed |
| pg_bigm             | Built | Failed |
| pg_cron             | Built | Built  |
| pg_ed25519          | Built | Failed |
| pg_hint_plan        | Built | Failed |
| pg_hll              | Built | Failed |
| pg_ivm              | Built | Failed |
| pg_net              | Built | Built  |
| pg_partman          | Built | Built  |
| pg_rational         | Built | Built  |
| pg_relusage         | Built | Built  |
| pg_repack           | Built | Built  |
| pg_safeupdate       | Built | Built  |
| pg_similarity       | Built | Failed |
| pg_topn             | Built | Built  |
| pgaudit             | Built | Failed |
| pgjwt               | Built | Built  |
| pgroonga            | Built | Built  |
| pgrouting           | Built | Built  |
| pgsql-http          | Built | Built  |
| pgtap               | Built | Built  |
| pgvector            | Built | Built  |
| plpgsql_check       | Built | Built  |
| plr                 | Built | Built  |
| postgis             | Built | Built  |
| repmgr              | Built | Built  |
| rum                 | Built | Built  |
| smlar               | Built | Failed |
| temporal_tables     | Built | Failed |
| timescaledb         | Built | Failed |
| timescaledb-apache  | Built | Failed |
| tsearch_extras      | Built | Built  |
| wal2json            | Built | Built  |
