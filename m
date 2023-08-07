From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] streamdeck-ui: 2.0.6 -> 3.0.1
Date: Mon, 07 Aug 2023 01:15:37 +0000
Message-ID: <247618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247618
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

- Added a `pythonPackages.qt6` override so that qt6 modules using are built with the correct `python` version when a Python module (e.g. `pyside6`) is built with a different Python package (e.g. `python311`).
- Added `egg_info` to `pyside6` and `shiboken6`. This is required for `streamdeck-ui` to find its `pyside6` dependency. See https://github.com/NixOS/nixpkgs/issues/167452 for background on a similar problem in `pyside2`.
- Updated upstream repository to the actively maintained fork. See: https://github.com/timothycrosley/streamdeck-ui/issues/357#issuecomment-1654606072
- Added systemd user service to the package.
- Updated version `2.0.6` -> `3.0.1`.
- Split the desktop item into one that launches normally and one with the `--no-ui` flag. The `programs.streamdeck-ui.autoLaunch` flag will launch the `--no-ui` item for consistency with current behavior. The default (visible) desktop item no longer needs `--no-ui` because the application properly handles multiple instances being launched as of version `2.0.14`.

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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/247618
base-commit: 3cba01e8ab6de58f0836218b3da0c5930adaed62
