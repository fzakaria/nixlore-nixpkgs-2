From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_postgresqlPackages.plv8:_2.3.15_=E2=86=92_3.0.0?=
Date: Mon, 27 Dec 2021 11:01:56 +0000
Message-ID: <150751.c1001508784@nixpkgs.nixlore.dev>
In-Reply-To: <150751@nixpkgs.nixlore.dev>
References: <150751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150751#issuecomment-1001508784
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I upgraded by running `UPDATE pg_proc SET probin = '$libdir/plv8-3.0.0' WHERE proname LIKE 'plv8%';` inside `sudo -u postgres psql database-using-plv8` and now PostgreSQL crashes with the following:

```
Dec 27 11:28:24 azazel postgres[1480188]: #
Dec 27 11:28:24 azazel postgres[1480188]: # Fatal error in ../../src/api/api.cc, line 5674
Dec 27 11:28:24 azazel postgres[1480188]: # Embedder-vs-V8 build configuration mismatch. On embedder side pointer compression is DISABLED while on V8 side it's ENABLED.
Dec 27 11:28:24 azazel postgres[1480188]: #
Dec 27 11:28:24 azazel postgres[1480188]: #
Dec 27 11:28:24 azazel postgres[1480188]: #
Dec 27 11:28:24 azazel postgres[1480188]: #FailureMessage Object: 0x7fff3ef0a950
Dec 27 11:28:24 azazel postgres[1480188]: ==== C stack trace ===============================
Dec 27 11:28:24 azazel postgres[1480188]:     /nix/store/sln059q8y4hbgc4iwg9ncv1p9a6a2gm1-postgresql-and-plugins-11.14/lib/plv8-3.0.0.so(v8::base::debug::StackTrace::StackTrace()+0x16) [0x7f35555f40f6]
Dec 27 11:28:24 azazel postgres[1480188]:     /nix/store/sln059q8y4hbgc4iwg9ncv1p9a6a2gm1-postgresql-and-plugins-11.14/lib/plv8-3.0.0.so(+0x63af6c) [0x7f35546e6f6c]
Dec 27 11:28:24 azazel postgres[1480188]:     /nix/store/sln059q8y4hbgc4iwg9ncv1p9a6a2gm1-postgresql-and-plugins-11.14/lib/plv8-3.0.0.so(V8_Fatal(char const*, int, char const*, ...)+0x173) [0x7f35555eb013]
Dec 27 11:28:24 azazel postgres[1480188]:     /nix/store/sln059q8y4hbgc4iwg9ncv1p9a6a2gm1-postgresql-and-plugins-11.14/lib/plv8-3.0.0.so(v8::V8::Initialize(int)+0x43) [0x7f35546f5643]
Dec 27 11:28:24 azazel postgres[1480188]:     /nix/store/sln059q8y4hbgc4iwg9ncv1p9a6a2gm1-postgresql-and-plugins-11.14/lib/plv8-3.0.0.so(_PG_init+0x200) [0x7f35546d9600]
Dec 27 11:28:24 azazel postgres[1480188]:     postgres: pqe pqe [local] SELECT(+0x4d8679) [0x55be13e77679]
Dec 27 11:28:24 azazel postgres[1480188]:     postgres: pqe pqe [local] SELECT(load_external_function+0x22) [0x55be13e77d22]
Dec 27 11:28:24 azazel postgres[1480188]:     postgres: pqe pqe [local] SELECT(+0x4d9575) [0x55be13e78575]
Dec 27 11:28:24 azazel postgres[1480188]:     postgres: pqe pqe [local] SELECT(+0x4d9408) [0x55be13e78408]
Dec 27 11:28:24 azazel postgres[1480188]:     postgres: pqe pqe [local] SELECT(+0x2879d3) [0x55be13c269d3]
Dec 27 11:28:24 azazel postgres[1480188]:     postgres: pqe pqe [local] SELECT(+0x2868c2) [0x55be13c258c2]
Dec 27 11:28:24 azazel postgres[1480188]:     postgres: pqe pqe [local] SELECT(+0x287a7a) [0x55be13c26a7a]
Dec 27 11:28:24 azazel postgres[1480188]:     postgres: pqe pqe [local] SELECT(+0x286942) [0x55be13c25942]
Dec 27 11:28:24 azazel postgres[1480188]:     postgres: pqe pqe [local] SELECT(ExecInitExpr+0xad) [0x55be13c240cd]
Dec 27 11:28:24 azazel postgres[1480188]:     postgres: pqe pqe [local] SELECT(ExecInitExprList+0x2b) [0x55be13c241cb]
Dec 27 11:28:24 azazel postgres[1480188]:     postgres: pqe pqe [local] SELECT(+0x286a9a) [0x55be13c25a9a]
Dec 27 11:28:24 azazel postgres[1480188]:     postgres: pqe pqe [local] SELECT(ExecBuildProjectionInfoExt+0xf0) [0x55be13c27030]
Dec 27 11:28:24 azazel postgres[1480188]:     postgres: pqe pqe [local] SELECT(ExecAssignProjectionInfo+0x1f) [0x55be13c38c0f]
Dec 27 11:28:24 azazel postgres[1480188]:     postgres: pqe pqe [local] SELECT(ExecInitWindowAgg+0x1d7) [0x55be13c5b647]
Dec 27 11:28:24 azazel postgres[1480188]:     postgres: pqe pqe [local] SELECT(ExecInitNode+0x170) [0x55be13c35110]
Dec 27 11:28:24 azazel postgres[1480188]:     postgres: pqe pqe [local] SELECT(ExecInitSort+0x7e) [0x55be13c548de]
Dec 27 11:28:24 azazel postgres[1480188]:     postgres: pqe pqe [local] SELECT(ExecInitNode+0x1b2) [0x55be13c35152]
Dec 27 11:28:24 azazel postgres[1480188]:     postgres: pqe pqe [local] SELECT(ExecInitWindowAgg+0xe4) [0x55be13c5b554]
Dec 27 11:28:24 azazel postgres[1480188]:     postgres: pqe pqe [local] SELECT(ExecInitNode+0x170) [0x55be13c35110]
Dec 27 11:28:24 azazel postgres[1480188]:     postgres: pqe pqe [local] SELECT(standard_ExecutorStart+0x4a1) [0x55be13c2f171]
Dec 27 11:28:24 azazel postgres[1480188]:     postgres: pqe pqe [local] SELECT(PortalStart+0x2ac) [0x55be13d7770c]
Dec 27 11:28:24 azazel postgres[1480188]:     postgres: pqe pqe [local] SELECT(+0x3d4d52) [0x55be13d73d52]
Dec 27 11:28:24 azazel postgres[1480188]:     postgres: pqe pqe [local] SELECT(PostgresMain+0x142e) [0x55be13d755de]
Dec 27 11:28:24 azazel postgres[1480188]:     postgres: pqe pqe [local] SELECT(+0x3676f2) [0x55be13d066f2]
Dec 27 11:28:24 azazel postgres[1480188]:     postgres: pqe pqe [local] SELECT(PostmasterMain+0xd1b) [0x55be13d0760b]
Dec 27 11:28:24 azazel postgres[1480188]:     postgres: pqe pqe [local] SELECT(main+0x476) [0x55be13ab6a06]
Dec 27 11:28:24 azazel postgres[1480188]:     /nix/store/563528481rvhc5kxwipjmg6rqrl95mdx-glibc-2.33-56/lib/libc.so.6(__libc_start_main+0xd0) [0x7f3566995780]
Dec 27 11:28:24 azazel postgres[1480188]:     postgres: pqe pqe [local] SELECT(_start+0x2a) [0x55be13ab6aaa]
Dec 27 11:28:24 azazel postgres[1479308]: [1479308] LOG:  server process (PID 1480188) was terminated by signal 6: Aborted
```

Turns out the `Makefile` sets some extra `CCFLAGS` (https://github.com/plv8/plv8/pull/469). Adding them resolves the issue.
