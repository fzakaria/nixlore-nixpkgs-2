From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "qutebrowser: 2.5.4 -> 3.0.0"
Date: Sat, 26 Aug 2023 19:57:32 +0000
Message-ID: <251660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251660
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

PR #250171 was misrepresented as a version bump.  The package already supported qutebrowser 2.5.4 (on non-qt6 platforms) and 3.0.0 (on qt6 platforms).  That PR was actually a *deletion* of the non-qt6 version of qutebrowser.  Commits titled "X -> Y" are for version bumps, not deletions.

I've had PRs for cross-compilation of qt5 pending and gradually merging over the past six months; they culminate in the final goal of being able to cross-compile qutebrowser (on qt5).  I've been waiting for them to merge before starting on qt6.  It's really frustrating to have all that work thrown away by something like #250171.

- https://github.com/NixOS/nixpkgs/pull/227900
- https://github.com/NixOS/nixpkgs/pull/230171

If you want to speed up deprecation of qt5, please review the cross-compilation patches and get them merged so I can do the same thing for qt6.

## Things done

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
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

This reverts commit 180f7932cd3ca2483a39a6519812d70c0a12692f.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/251660
base-commit: d2d134fd8e85ffea3e84ef95c5afdd6cf682830c
