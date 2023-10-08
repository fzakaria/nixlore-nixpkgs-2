From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lomiri.qtmir: init at 0.7.2-unstable-2024-01-08
Date: Sun, 08 Oct 2023 18:03:21 +0000
Message-ID: <259804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259804
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Working towards #99090.

[QtMir](https://gitlab.com/ubports/development/core/qtmir) (AFAICT) is a Qt Platform Abstraction (QPA) plugin to make Qt a compositor for Mir (as in, the non-Wayland platform). It is used by Lomiri itself to start & communicate with Mir for graphics & desktop interactions.

QtMir only supports Mir 1.x officially. Mir 1.x *can* be packaged, but it has some problems. Upstream is aiming to convert QtMir from Mir 1.x (a Mir-only server) and MirAL to Mir 2.x (a Wayland compositor framework) and Miroil. We're going to do the same thing Debian has done in their Lomiri effort and package an upstream branch with the Mir 2.x migration instead of going with the regular QtMir. I have thus opted to change the `pname` and add some comments about this situation.

Upstream tests have not been made Mir 2.x compatible yet, so there's sadly no testing for this. Launching the `qtmir-demo-client` on top of my Miriway session (I assume any Wayland compositor will do) works, as does the entire Lomiri ecosystem on my WIP branch.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [x] aarch64-linux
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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/259804
base-commit: f1557a2d2c2c3cb59b6cdb5ff36b60be19a8832c
