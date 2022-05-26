From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] release-lib.nix: fix evaluation with Nix
Date: Thu, 26 May 2022 12:52:50 +0000
Message-ID: <174725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174725
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Previously, release-haskell.nix and release-python.nix could only be evaluated by Hydra.  But it's useful to be able to evaluate them with Nix as well, for quick tests of changes to them.

The problem for evaluation with Nix was if a set of derivations (like `haskellPackages`) containing a `recurseForDerivations` attribute was passed to `packagePlatforms`, the result would have `recurseForDerivations = {}`.  `recurseForDerivations` being set to a non-boolean value causes an evaluation failure in Nix (a nasty one too, without any backtrace).

We can't just remove `recurseForDerivations` in `packagePlatforms`, because its value is important and removing it causes other evaluation failures, so we have to make sure it's still set to its original value after.  This also requires a change to `_mapTestOnHelper`, so that it ignores the `recurseForDerivations` attribute of any package set passed to it, so it doesn't try to find the `meta.platforms` of the `recurseForDerivations` boolean.

This change shouldn't impact Hydra.  I tested that the result of `hydra-eval-jobs` is the same before and after this change for release-python.nix and release-haskell.nix.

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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/174725
base-commit: ec5c98e943162e4b96e6016c79150be51b6f9508
