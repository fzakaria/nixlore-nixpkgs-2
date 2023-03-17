From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pypy3Packages.greenlet: Hide the derivation
Date: Fri, 17 Mar 2023 16:59:53 +0000
Message-ID: <221693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221693
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Description of changes

greenlet is a built-in module on PyPy.  The third-party greenlet module is incompatible with PyPy.  Python packages that declare a greenlet dependency in their packaging metadata have this dependency satisfied by the built-in package on PyPy and the third-party package on CPython.

Some Pytho0n packages in nixpkgs have greenlet supplied as a build input.  This breaks on PyPy because there is currently no logic in place to automatically substitute the builtin package in that case.

This change is meant to supply this automatic substitution - by automatically making the greenlet derivation null on PyPy.

An example of a package that this fixes is `pypy3Packages.pytest-twisted`.  Before the change, it fails to build:
```
nix-repl> :b legacyPackages.x86_64-linux.pypy3Packages.pytest-twisted
error: greenlet-2.0.2 not supported for interpreter pypy3.9
```
and after the change it succeeds:
```
nix-repl> :b legacyPackages.x86_64-linux.pypy3Packages.pytest-twisted

This derivation produced the following outputs:
  dist -> /nix/store/mr5i47ipv02wvq1q9zbig6ca1ywyz6k7-pypy3.9-pytest-twisted-1.13.2-dist
  out -> /nix/store/9jl9zzl0sl1qzcr8yadaz51y61i05dn2-pypy3.9-pytest-twisted-1.13.2
```
###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/221693
base-commit: 95f2b5212467c3c31670149834cee61fd257b2aa
