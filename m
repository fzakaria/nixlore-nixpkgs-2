From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/no-x-libs: don't mask self/super in nested override
Date: Fri, 27 Jan 2023 17:26:31 +0000
Message-ID: <212988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212988
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From SuperSandro2000's post-merge review of the PR adding this, nixos/no-x-libs: add qtbase. (#212460)

Sandro added a comment about this after I had already merged it; self'/super' previously masked the top level self/super.

###### Description of changes
No build changes intended.

Tested:
```
ckie@cookiemonster ~/git/nixpkgs -> nix-build -E 'let tlp= import ./. {}; in (tlp.nixos ({pkgs, ...}:{ environment.noXlibs = true; boot.isContainer = true; system.build.a = pkgs.murmur;})).a'
/nix/store/fggw966hdanpkqfb15yynxv9fmm4xwyn-murmur-1.4.287
```
And also with:
```
ckie@cookiemonster ~/git/nixpkgs -> nix-build -E 'let tlp= import ./. {}; in (tlp.nixos ({pkgs, ...}:{ environment.noXlibs = true; boot.isContainer = true;})).config.system.build.toplevel'
trace: warning: system.stateVersion is not set, defaulting to 23.05. Read why this matters on https://nixos.org/manual/nixos/stable/options.html#opt-system.stateVersion.
/nix/store/7g40zzrxayqjg7fd0981znr81v27mz1a-nixos-system-nixos-23.05pre-git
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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/212988
base-commit: ac33709e05bf5a87b7dc07f47a39369a9f8f37ae
