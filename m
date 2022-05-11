From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: use postgres 14 for 22.05
Date: Wed, 11 May 2022 23:52:23 +0000
Message-ID: <171459.c1124391362@nixpkgs.nixlore.dev>
In-Reply-To: <171459@nixpkgs.nixlore.dev>
References: <171459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171459#issuecomment-1124391362
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`postgresqlPackages.cstore_fdw` is broken, but was already broken with PostgreSQL 13:

```
Makefile:50: *** PostgreSQL 9.3 to 12 is required to compile this extension.  Stop.
```

`postgresqlPackages.age` is broken, but was already broken with PostgreSQL 13. Bumping `age` to 0.7.0 does not fix it:

```
src/backend/catalog/ag_catalog.c: In function 'ag_ProcessUtility_hook':
src/backend/catalog/ag_catalog.c:97:68: error: incompatible type for argument 4 of 'prev_process_utility_hook'
[...]
```

`postgresqlPackages.pipelinedb` is broken, but was already broken with PostgreSQL 13.

```
cc -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Werror=vla -Wendif-labels -Wmissing-format-attribute -Wimplicit-fallthrough=3 -Wformat-security -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-format-truncation -Wno-stringop-truncation -g -O2 -fPIC -I./include -I/nix/store/g53m30gvar36i5jbz09ljp2am9fw10kx-postgresql-13.6/include -I. -I./ -I/nix/store/g53m30gvar36i5jbz09ljp2am9fw10kx-postgresql-13.6/include/server -I/nix/store/g53m30gvar36i5jbz09ljp2am9fw10kx-postgresql-13.6/include/internal -I/nix/store/gpcq6ybkc13cj6rww62afasagi6ws557-icu4c-71.1-dev/include -D_GNU_SOURCE -I/nix/store/m6rx24dcdqi7m1xqha95l39jl6rwmnmk-libxml2-2.9.14-dev/include/libxml2   -c -o src/analyzer.o src/analyzer.c
In file included from src/analyzer.c:17:
./include/compat.h:15:10: fatal error: nodes/relation.h: No such file or directory
```

`postgresqlPackages.pg_safeupdate` 1.2 was newly broken with PostgreSQL 14. I just added a commit to bump it to 1.4, which fixes the build.

All the other `postgresqlPackages.*` build fine.
