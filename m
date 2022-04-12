From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fixLibtool(): replace /usr/bin/file in ./configure, add file to common-path.nix
Date: Tue, 12 Apr 2022 21:54:36 +0000
Message-ID: <168413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168413
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a much cleaner replacement for #166879, but it will cause everything to rebuild.

###### Description of changes

libtool's `libtool.m4` script assumes that `file` is available, and can be found at `/usr/bin/file` (this path is [hardwired](https://git.savannah.gnu.org/cgit/libtool.git/tree/m4/libtool.m4?h=v2.4.6&id=f09d00cbcf924c378573163e244fffeb8d28005f#n1346)).  Furthermore, this script is vendored into the `./configure` scripts of an enormous number of packages.  Without this PR, you will frequently see errors like this during the `configurePhase` when the sandbox is enabled:
```
  ./configure: line 9595: /usr/bin/file: command not found
```
Due mostly to luck, this error does not affect native compiles on nixpkgs' two most popular platforms, `x86_64-linux` and `aarch64-linux`. However it will cause incorrect linker flag detection and a failure to generate shared libraries for sandboxed cross-builds to a `x86_64-linux` host as well as any sandboxed build (cross or native) for the following hosts: `x86_64-freebsd`, `*-hpux`, `*-irix`, `mips64*-linux`, `powerpc*-linux`, `s390x-linux`, `s390x-tpf`, `sparc-linux`, and `*-solaris`.

This PR fixes the problem by adding [an extra line](https://github.com/NixOS/nixpkgs/pull/168413/commits/0bec8faa22ddeb050b5f769b224a81d8cdd9c7d4#diff-7c7ca80928136cfc73a02d5b28350bd900e331d6d304857053ffc9f7beaad576R1004) to the `if`-block which calls `fixLibtool()` in `pkgs/stdenv/generic/setup.sh`.  This extra line will scan the unpacked source code for executable files named `configure` which contain the following text:
```
GNU Libtool is free software; you can redistribute it and/or modify
```
This text is taken to be an indicator of a vendored `libtool.m4`.  When it is found, the configure script containing it is subjected to `sed -i s_/usr/bin/file_file_` which replaces all occurrences of `/usr/bin/file` with `file`, and the mtime of the file is preserved across this replacement.

Additionally, the `file` package is now considered to be part of `stdenv`.  It has been added to `common-path.nix` so that the `file` binary will be found in the `$PATH` of every build, except for the bootstrap-tools and the first few stages of stdenv boostrapping.

Verified no regressions under:
```
  nix-build --arg pkgs 'import ./. {}' ./lib/tests/release.nix
```
This commit allows the following commands to complete, which should enable Hydra to produce bootstrap-files for mips64el:
```
  nix-build \
    --option sandbox true \
    --option sandbox-fallback false \
    pkgs/top-level/release-cross.nix \
    -A bootstrapTools.mips64el-linux-gnuabi64.build

  nix-build \
    --option sandbox true \
    --option sandbox-fallback false \
    . \
    -A pkgsCross.mips64el-linux-gnuabi64.nix_2_4
```
CC: @sternenseemann, @SuperSandro2000

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
  - [x] powerpc64le-linux
  - [x] mips64el-linux
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
```
[nix-shell:~/.cache/nixpkgs-review/rev-5952698e53b489a2e92e5b87b765a1577678ed90]$ cat report.json
{
    "blacklisted": [],
    "broken": [],
    "built": [],
    "failed": [],
    "non-existant": [],
    "pr": null,
    "system": "x86_64-linux",
    "tests": []
}
[nix-shell:~/.cache/nixpkgs-review/rev-5952698e53b489a2e92e5b87b765a1577678ed90]$ cat report.md
Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
```
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/168413
base-commit: 9e461b9399d686028e6f5f237122f066166f8a40
