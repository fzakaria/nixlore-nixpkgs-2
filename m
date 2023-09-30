From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python310Packages.rapidfuzz: make numpy optional
Date: Sat, 30 Sep 2023 06:23:12 +0000
Message-ID: <258152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258152
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

`numpy` is added as a dependency for `rapidfuzz` in #137296.

Here we make it an _optional_ dependency, which is consistent with
upstream and greatly reduces the closure size (by ~300 MiB, as reported by nix-tree).

**References:**
- Upstream setup.py: https://github.com/maxbachmann/RapidFuzz/blob/main/setup.py
- Related discussions: https://github.com/NixOS/nixpkgs/pull/137296#issuecomment-1620029339

**Notes:**
- This is my first attempt to contribute to nixpkgs so there might be problems... Sorry about that in advance!
- I did not succeed in running `nixpkgs-review` myself as it crashes my puny system (not enough memory).
> **Update:** I will try to rerun `nixpkgs-review` after ofborg-eval, as pointed out in https://github.com/NixOS/nixpkgs/pull/258152#issuecomment-1741741074.

## Things done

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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/258152
base-commit: 0396d3b0fb7f62ddc79a506ad3e6124f01d2ed0a
