From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] palemoon: Drop
Date: Thu, 18 May 2023 07:01:26 +0000
Message-ID: <232571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232571
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

It has Python 2.x as a build-time dependency, which has been EOL for years and was finally marked as insecure in https://github.com/NixOS/nixpkgs/pull/201859. As such, it has been unbuildable on master without enabling insecure packages for almost half a year.

Upstream has no plans to migrate their build system away from py2 (though they might accept help with it), so we'll have to drop it: https://forum.palemoon.org/viewtopic.php?f=62&t=28863&p=232152

---

I've tried replacing `python2` with `pypy`, but that doesn't seem to work:
```
building
 0:00.63(B /nix/store/nnis9ph3wj866bbs0lalbf22i5bq8yry-gnumake-4.4.1/bin/make -f client.mk MOZ_PARALLEL_BUILD=1 -s configure
 0:02.43(B Clobber not needed.
 0:04.29(B Generating /build/source/configure
 0:04.30(B Generating /build/source/platform/configure
 0:04.30(B Generating /build/source/platform/js/src/configure
78 0:04.31(B cd /build/source/obj-x86_64-pc-linux-gnu
78 0:04.31(B /build/source/configure
78 0:04.55(B Traceback (most recent call last):
78 0:04.56(B   File "/build/source/configure.py", line 14, in <module>
78 0:04.56(B     from mozbuild.configure import ConfigureSandbox
78 0:04.56(B   File "/build/source/platform/python/mozbuild/mozbuild/configure/__init__.py", line 153, in <module>
78 0:04.56(B     class ConfigureSandbox(dict):
78 0:04.56(B   File "/build/source/platform/python/mozbuild/mozbuild/configure/__init__.py", line 193, in ConfigureSandbox
78 0:04.56(B     for b in ('None', 'False', 'True', 'int', 'bool', 'any', 'all', 'len',
78 0:04.56(B   File "/build/source/platform/python/mozbuild/mozbuild/configure/__init__.py", line 196, in <dictcomp>
78 0:04.56(B     if b in __builtins__},
78 0:04.56(B TypeError: 'module' object is not iterable
78 0:04.56(B *** Fix above errors and then restart with\
78 0:04.56(B                "/nix/store/nnis9ph3wj866bbs0lalbf22i5bq8yry-gnumake-4.4.1/bin/make -f client.mk build"
78 0:04.56(B make: *** [client.mk:370: configure] Error 1
```
Forum reports indicate that building with [tauthon](https://github.com/naftaliharris/tauthon) would work but I don't know what the attitude towards introducing that is, or if/how they address any CVEs that py2 has accumulated / will accumulate.

CC @AndersonTorres

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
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
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/232571
base-commit: 4005b64d8624ce22c2aff7c7067a351e955ea132
