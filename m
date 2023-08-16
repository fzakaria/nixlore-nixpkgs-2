From: "sgillespie" <sgillespie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build musl postgresql 11-13
Date: Wed, 16 Aug 2023 20:25:58 +0000
Message-ID: <249614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249614
X-GitHub-Login: sgillespie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Beginning around commit 8d4a81b1851be7823e23d26bd02abcfb902d2bef, postgres < 14 will not build with musl:
```
applying patch /nix/store/nw16qmh7d14a3w00i55qi185pnwf8rjs-disable-test-collate.icu.utf8.patch?id=56999e6d0265ceff5c5239f85fdd33e146f06cb7
patching file src/test/regress/parallel_schedule
Hunk #1 FAILED at 86.
1 out of 1 hunk FAILED -- saving rejects to file src/test/regress/parallel_schedule.rej
```
### Steps To Reproduce
```
nix build nixpkgs#pkgsCross.musl64.postgresql_11
```
### Expected behavior

Postgresql successfully builds

### Screenshots
Here is the full output:
```
nix build nixpkgs#pkgsCross.musl64.postgresql_11 -v -L
this derivation will be built:
  /nix/store/n12czg5xxl31yc4m12wdd8s9n7cykakz-postgresql-x86_64-unknown-linux-musl-11.20.drv
building '/nix/store/n12czg5xxl31yc4m12wdd8s9n7cykakz-postgresql-x86_64-unknown-linux-musl-11.20.drv'...
postgresql-x86_64-unknown-linux-musl> unpacking sources
postgresql-x86_64-unknown-linux-musl> unpacking source archive /nix/store/6wppxhl9z6p1h66g6jl2gjcxvvfh5j0p-postgresql-11.20.tar.bz2
postgresql-x86_64-unknown-linux-musl> source root is postgresql-11.20
postgresql-x86_64-unknown-linux-musl> setting SOURCE_DATE_EPOCH to timestamp 1683582148 of file postgresql-11.20/INSTALL
postgresql-x86_64-unknown-linux-musl> patching sources
postgresql-x86_64-unknown-linux-musl> applying patch /nix/store/swgv1lhvjch4mwhwznvzm55brv4rsfqc-disable-resolve_symlinks.patch
postgresql-x86_64-unknown-linux-musl> patching file src/common/exec.c
postgresql-x86_64-unknown-linux-musl> Hunk #1 succeeded at 223 (offset 5 lines).
postgresql-x86_64-unknown-linux-musl> applying patch /nix/store/3a7xq2qhxw2r7naqmc53akmx7yvz0mkf-less-is-more.patch
postgresql-x86_64-unknown-linux-musl> patching file src/include/fe_utils/print.h
postgresql-x86_64-unknown-linux-musl> applying patch /nix/store/j41p2lkvnmcvc76x64pxy8lh4vd838sy-hardcode-pgxs-path.patch
postgresql-x86_64-unknown-linux-musl> patching file src/common/config_info.c
postgresql-x86_64-unknown-linux-musl> Hunk #1 succeeded at 117 (offset -1 lines).
postgresql-x86_64-unknown-linux-musl> applying patch /nix/store/75a44m59dwpwwgm7pcwwh9hmlx17gq63-specify_pkglibdir_at_runtime.patch
postgresql-x86_64-unknown-linux-musl> patching file src/port/path.c
postgresql-x86_64-unknown-linux-musl> Hunk #1 succeeded at 748 (offset 34 lines).
postgresql-x86_64-unknown-linux-musl> Hunk #2 succeeded at 761 (offset 34 lines).
postgresql-x86_64-unknown-linux-musl> applying patch /nix/store/zpsqrnfpmmw840vr6xgsmynp6k4lk3ki-findstring.patch
postgresql-x86_64-unknown-linux-musl> patching file src/Makefile.global.in
postgresql-x86_64-unknown-linux-musl> applying patch /nix/store/xqla8p1v4nhw1dpxd5yy8cr54bvm1wiv-locale-binary-path.patch
postgresql-x86_64-unknown-linux-musl> patching file src/backend/commands/collationcmds.c
postgresql-x86_64-unknown-linux-musl> Hunk #1 succeeded at 548 (offset -63 lines).
postgresql-x86_64-unknown-linux-musl> applying patch /nix/store/nw16qmh7d14a3w00i55qi185pnwf8rjs-disable-test-collate.icu.utf8.patch?id=56999e6d0265ceff5c5239f85fdd33e146f06cb7
postgresql-x86_64-unknown-linux-musl> patching file src/test/regress/parallel_schedule
postgresql-x86_64-unknown-linux-musl> Hunk #1 FAILED at 86.
postgresql-x86_64-unknown-linux-musl> 1 out of 1 hunk FAILED -- saving rejects to file src/test/regress/parallel_schedule.rej
```
### Additional context

The patches introduced in the above commit appear to be specific to Postgresql 14.x

### Notify maintainers

@thoughtpolice @danbst @globin @marsam @ivan @ma27
### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.43, NixOS, 23.11 (Tapir), 23.11.20230807.5a8e924`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/249614
