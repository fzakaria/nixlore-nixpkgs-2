From: "robx" <robx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pg_selfupdate doesn't build with postgresql-16 on macos
Date: Thu, 28 Sep 2023 12:07:55 +0000
Message-ID: <257827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257827
X-GitHub-Login: robx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

This works (`postgresql_15.withPackages(p: [p.pg_safeupdate])`):
```
$ nix build -I nixpkgs=flake:nixpkgs --impure --expr '(with import <nixpkgs> {}; postgresql_15.withPackages(p: [p.pg_safeupdate]))'
```
This fails (`postgresql_16.withPackages(p: [p.pg_safeupdate])`):
```
$ nix build -I nixpkgs=flake:nixpkgs --impure --expr '(with import <nixpkgs> {}; postgresql_16.withPackages(p: [p.pg_safeupdate]))'
error: builder for '/nix/store/f283g787wa80sj9ck95r2ni6m7grx6s3-pg-safeupdate-1.4.drv' failed with exit code 1;
       last 10 log lines:
       > source root is source
       > patching sources
       > configuring
       > no configure script, doing nothing
       > building
       > build flags: SHELL=/nix/store/dvk14kpsjv70jcqlj6z3izxwchka3ic3-bash-5.2-p15/bin/bash
       > cc -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Werror=vla -Werror=unguarded-availability-new -Wendif-labels -Wmissing-format-attribute -Wformat-security -fno-strict-aliasing -fwrapv -Wno-unused-command-line-argument -g -O2  -fvisibility=hidden -I. -I./ -I/nix/store/nm0qqgi36p8jb8v9gm4wdg83sx23v8lg-postgresql-16.0/include/server -I/nix/store/nm0qqgi36p8jb8v9gm4wdg83sx23v8lg-postgresql-16.0/include/internal -I/nix/store/pxkr1rdqdbnpbf081ydfw6avbmrxnsv4-icu4c-73.2-dev/include -I/nix/store/khl24xnhdvddh40w9q0zx8kn41mv9i4g-libxml2-2.11.5-dev/include/libxml2 -I/nix/store/jx3nl1cnf6niza5i8255bvff156ni4hr-lz4-1.9.4-dev/include -I/nix/store/gwcfgzcz4rhiahi3g27l0n548gfw9kn8-zstd-1.5.5-dev/include   -c -o safeupdate.o safeupdate.c
       > cc -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Werror=vla -Werror=unguarded-availability-new -Wendif-labels -Wmissing-format-attribute -Wformat-security -fno-strict-aliasing -fwrapv -Wno-unused-command-line-argument -g -O2  -fvisibility=hidden safeupdate.o -L/nix/store/1qipb24pnm55f9l2k6l7d89k0jl8sp7k-postgresql-16.0-lib/lib  -L/nix/store/i6skdxjya738cq5hcmx45cd5kdyq3xii-libxml2-2.11.5/lib -L/nix/store/xi3i64k4l3p7pxazixsmhf4y05s9g5pz-lz4-1.9.4/lib -L/nix/store/aklwi0pvynly8mv7n9ckjvv1lhz87a1y-zstd-1.5.5/lib  -Wl,-dead_strip_dylibs  -fvisibility=hidden -bundle -bundle_loader /nix/store/nm0qqgi36p8jb8v9gm4wdg83sx23v8lg-postgresql-16.0/bin/postgres -o safeupdate.dylib
       > installing
       > install: cannot stat 'safeupdate.so': No such file or directory
```
This works (`postgresql_16.withPackages(p: [p.pg_safeupdate])` patched to cp `.dylib` to `.so`):
```
$ nix build -I nixpkgs=flake:nixpkgs --impure --expr '(with import <nixpkgs> {}; postgresql_16.withPackages(p: [(p.pg_safeupdate.overrideAttrs (old: {installPhase="mkdir -p $out/bin; cp safeupdate.dylib safeupdate.so; install -D safeupdate.so -t $out/lib";}))]))'
```
I have no idea what exactly changed, but it looks like make implicit rules are involved? I think the build is done via https://github.com/eradman/pg-safeupdate/blob/master/Makefile in the end...

### Additional context

https://github.com/PostgREST/postgrest/issues/2973

### Notify maintainers

@thoughtpolice @danbst

### Metadata
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.3`
 - channels(rob): `""`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/257827
