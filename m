From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: postgresql tests fail in pkgsMusl
Date: Thu, 16 Dec 2021 05:36:00 +0000
Message-ID: <150930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150930
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The tests for `postgresql` fail for `pkgsMusl.postgresql`.

Here's the test output on `nixos-21.11` commit 573095944e7:

[file.txt](https://github.com/NixOS/nixpkgs/files/7724807/file.txt)


The failing test lines are:

```console
$ nix-build -A pkgsMusl.postgresql
this derivation will be built:
  /nix/store/rx4di64xhxr9rszpddrh7rp89m0qzk01-postgresql-13.4.drv
building '/nix/store/rx4di64xhxr9rszpddrh7rp89m0qzk01-postgresql-13.4.drv'...
unpacking sources
unpacking source archive /nix/store/j76apgvazybh6fhiif7yj67xnfj6x7fr-postgresql-13.4.tar.bz2
source root is postgresql-13.4
...
PATH="/build/postgresql-13.4/tmp_install/nix/store/ymyaxiha5d4c48dxwccjfr3iqdxh4vmw-postgresql-13.4/bin:$PATH" LD_LIBRARY_PATH="/build/postgresql-13.4/tmp_install/nix/store/fwx1f5x7hy0kf46rj52qfiw88wq6mnl2-postgresql-13.4-lib/lib"  ../../../src/test/regress/pg_regress --temp-instance=./tmp_check --inputdir=. --bindir=     --dlpath=. --max-concurrent-tests=20  --schedule=./parallel_schedule  
============== creating temporary instance            ==============
============== initializing database system           ==============
============== starting postmaster                    ==============
running on port 64468 with PID 27232
============== creating database "regression"         ==============
CREATE DATABASE
ALTER DATABASE
============== running regression test queries        ==============
test tablespace                   ... ok          272 ms
parallel group (20 tests):  regproc name varchar int2 char int4 text oid money int8 float4 txid pg_lsn boolean float8 uuid bit enum numeric rangetypes
     boolean                      ... ok          110 ms
     char                         ... ok           78 ms
...
     tsrf                         ... ok           64 ms
     tid                          ... ok           69 ms
     tidscan                      ... ok           57 ms
     collate.icu.utf8             ... FAILED      472 ms
     incremental_sort             ... ok          207 ms
parallel group (6 tests):  collate.linux.utf8 amutils psql_crosstab psql rules stats_ext
     rules                        ... ok          388 ms
     psql                         ... ok          275 ms
     psql_crosstab                ... ok           62 ms
...
     tsearch                      ... ok          382 ms
     tsdicts                      ... ok          161 ms
     foreign_data                 ... FAILED      729 ms
     window                       ... ok          486 ms
     xmlmap                       ... ok          178 ms
...
```

A couple more things:

- I imagine this problem also occurs on `master`, but I didn't actually run the build.
- I'm not sure if this test is an actual issue, or just some minor problem in the postgresql test suite.
- I didn't check the other versions of postgresql to see if they also have a similar problem.
- I didn't check if `pkgsMusl.postgresql` builds correctly in previous versions of nixpkgs.

### Notify maintainers

I'm not sure who is interested in `pkgsMusl` problems.  Maybe @sternenseemann knows?

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.81, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5pre20211126_55275fc`
 - channels(root): `"nixos-21.11.334247.573095944e7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: pkgsMusl.postgresql
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/150930
