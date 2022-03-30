From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Always sanitize derivation name
Date: Wed, 30 Mar 2022 08:35:52 +0000
Message-ID: <166383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166383
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Make `mkDerivation` robust.

Fixes #166265

~Naive change stats: https://github.com/NixOS/nixpkgs/pull/166383/checks?check_run_id=5751113354~
~2.7% total alloc, 8% call increase~

With optimization: mixed stats.

TODO
 - [x] optimize sanitizeDerivationName
 - [x] time benchmark. Normally I'd be ok to rely on mem stats alone, but I don't trust regex without a good time measurement (which ofborg can't provide)

Before
```
benchmarking ~/nix/result/bin/nix-instantiate -A nixosTests.acme
time                 16.87 s    (15.23 s .. 18.43 s)
                     0.999 R²   (0.995 R² .. 1.000 R²)
mean                 16.71 s    (16.52 s .. 16.99 s)
std dev              294.7 ms   (27.40 ms .. 373.5 ms)
variance introduced by outliers: 19% (moderately inflated)

```
After
```
benchmarking ~/nix/result/bin/nix-instantiate -A nixosTests.acme
time                 16.77 s    (16.33 s .. 17.14 s)
                     1.000 R²   (1.000 R² .. 1.000 R²)
mean                 16.71 s    (16.66 s .. 16.79 s)
std dev              81.45 ms   (16.44 ms .. 107.6 ms)
variance introduced by outliers: 19% (moderately inflated)

```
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
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/166383
base-commit: 3344cea254129714919142494ec3e9e75aa09891
