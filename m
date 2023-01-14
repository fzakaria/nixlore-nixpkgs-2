From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fstar: use proper z3 version and build .checked files
Date: Sat, 14 Jan 2023 04:14:15 +0000
Message-ID: <210627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210627
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This gets rid of warnings 241 and 282 and also speeds up fstar.exe.

Previously, I would get the following output from `fstar.exe` when building a tutorial file:
```bash
$ fstar.exe Part1.GettingOffTheGround.fst
/nix/store/f8nas9mfl1acnb3l43f4afd84d1vsv7q-fstar-2022.01.15/lib/fstar/prims.fst(0,0-0,0): (Warning 241) Unable to load /nix/store/f8nas9mfl1acnb3l43f4afd84d1vsv7q-fstar-2022.01.15/lib/fstar/prims.fst.checked since checked file /nix
/store/f8nas9mfl1acnb3l43f4afd84d1vsv7q-fstar-2022.01.15/lib/fstar/prims.fst.checked does not exist; will recheck /nix/store/f8nas9mfl1acnb3l43f4afd84d1vsv7q-fstar-2022.01.15/lib/fstar/prims.fst (suppressing this warning for further
 modules)
(Warning 282) Expected Z3 version "Z3 version 4.8.5", got "Z3 version 4.8.15 - 64 bit
"
Please download the version of Z3 corresponding to your platform from:
https://github.com/FStarLang/binaries/tree/master/z3-tested
and add the bin/ subdirectory into your PATH

Verified module: Part1.GettingOffTheGround
All verification conditions discharged successfully
```
Now I get this instead:
```bash
$ fstar.exe Part1.GettingOffTheGround.fst
Verified module: Part1.GettingOffTheGround
All verification conditions discharged successfully
```
###### Things done

- Built on platform(s)
  - [X] x86_64-linux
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
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

cc @gebner @pnmadelaine @W95Psp

---
GitHub: https://github.com/NixOS/nixpkgs/pull/210627
base-commit: e75e7234275c413d038341764a3426245e0fb174
