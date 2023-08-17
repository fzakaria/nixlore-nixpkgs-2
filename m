From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3.pkgs.pyproject-api: 1.5.0 -> 1.5.4
Date: Thu, 17 Aug 2023 21:18:26 +0000
Message-ID: <249815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249815
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This version update needs to be made in lockstep with `wheel` being updated to 0.41.1 due to changes in https://github.com/pypa/wheel/pull/552 and how `pyproject-api` has chosen to adapt to them in its tests (in https://github.com/tox-dev/pyproject-api/commit/91cb132eb6cbe5e4c08773b4302ddc80baaedca1).

https://github.com/tox-dev/pyproject-api/releases/tag/1.5.4
https://github.com/tox-dev/pyproject-api/releases/tag/1.5.3
https://github.com/tox-dev/pyproject-api/releases/tag/1.5.2
https://github.com/tox-dev/pyproject-api/releases/tag/1.5.1

I am making and merging this change against the `python-updates` branch because that is being used to house and test Python bootstrapping changes that includes the update to `wheel`. Please still feel free to review this, and I will carry over the feedback over to that branch.

Note: setuptools-scm is removed from `nativeBuildInputs` not because it isn't being used but because it is used indirectly by hatch-vcs and will already be included by it.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/249815
base-commit: 9d3097af0ff2d43a2524723d6e169297b1b8356e
