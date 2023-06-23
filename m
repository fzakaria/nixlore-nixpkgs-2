From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fallout-ce: init at 1.0.0
Date: Fri, 23 Jun 2023 19:42:51 +0000
Message-ID: <239450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239450
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Introduce [fallout-ce](https://github.com/alexbatalov/fallout1-ce), an open source re-implementation of the classic game.

Note this is the engine only, the original game assets are still required (available on digital platforms). Build steps are adapted from their [CI](https://github.com/alexbatalov/fallout1-ce/blob/55fb75bc7799830ac1a6dab71555fb9ef8c1e690/.github/workflows/release.yml#L146).

See also: [fallout2-ce PR](https://github.com/NixOS/nixpkgs/pull/239451)

REVIEW REQUESTS:

1. ~This game uses the 'Sustainable Use License' which I do not see as listed in `lib/licences.nix` - how should we proceed? [Here](https://github.com/NixOS/nixpkgs/blob/a2a7650c472726517c303bdb55d784829cf3ebdf/pkgs/applications/networking/n8n/default.nix#L43) is the only other usage of it within `nixpkgs`.~ Edit: I've made a [PR](https://github.com/NixOS/nixpkgs/pull/239455) for the licence.
1. The binary name is `fallout-ce` but the project is branded `fallout1-ce`, I have hewn to the original name but am open.
1. I was unable to have `substituteInPlace` handle the `${foo}` strings in the Makefile without triggering nix interpolation, so used a two pass process instead. I'm sure there's a better way of doing this.

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/239450
base-commit: 9949be2f80b9eeb671e3260ea80df59194400b59
