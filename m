From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libtool: fix /usr/bin/file impurity
Date: Fri, 01 Apr 2022 21:52:02 +0000
Message-ID: <166879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166879
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

In libtool<=2.4.6 the libtool.m4 script assumes that `file` is available, and can be found at `/usr/bin/file` ([this path is hardwired](https://git.savannah.gnu.org/cgit/libtool.git/tree/m4/libtool.m4?h=v2.4.6&id=f09d00cbcf924c378573163e244fffeb8d28005f#n1346)).  This fails for sandboxed builds.  This script is vendored into the `./configure` scripts of an enormous number of packages.

The use of /usr/bin/file in ./configure scripts affects sandboxed cross-builds to a `x86_64-linux` hosts as well as all sandboxed builds     (cross and native) to  `x86_64-freebsd`, `*-hpux`, `*-irix`,     `mips64*-linux`, `powerpc*-linux`, `s390x-linux`, `s390x-tpf`,  `sparc-linux`,     and `*-solaris`.

## (Immediate) Motivation

This is [currently preventing](https://logs.nix.ci/?attempt_id=eeeefd2c-7df3-4852-97e9-c2063960f67b&key=nixos%2Fnixpkgs.166484) the generation of Hydra-built `bootstrap-files` for mips64el-linux-gnuabi64, and will affect many of the other new platforms we try to bootstrap on.

The build of the `pcre` package (and a few others) emits these lines when its configure script is run:
```
  ./configure: line 9843: /usr/bin/file: No such file or directory
  ./configure: line 9851: /usr/bin/file: No such file or directory
  ./configure: line 9859: /usr/bin/file: No such file or directory
  ...
  checking whether to build shared libraries... no
```
The build does not fail until much later, when make-bootstrap-files.nix tries to make a copy libpcre.so, which was never built.

## Solution

An earlier revision of this PR tried to use fancy `stdenv` adapters to fix this problem without causing mass rebuilds.  SuperSandro2000's [suggestion](https://github.com/NixOS/nixpkgs/pull/166879#discussion_r847783773) to simply apply the fix everywhere seems like it will be more maintainable.

Currently this PR adds a new top-level expression `replaceUsrBinFile` which will check to see if the package being built has a vendored `libtool.m4` older than 2.4.7.  If it does, then it will `substituteInPlace ./configure --replace /usr/bin/file ${buildPackages.file}/bin/file`.  If it does *not* find this, it will abort the build with an error message.  This ensures that maintainers will remove the `replaceUsrBinFile` as soon as upstream regenerates their autoconf with an unaffected libtool >= 2.4.7.

This commit also adds `replaceUsrBinFile` to `nativeBuildInputs` of a large number (but not all) of the packages that need it.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [X] mips64el-linux cross from x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/166879
base-commit: a45970701125d3a304df7f2f33c7b33b6653ca14
