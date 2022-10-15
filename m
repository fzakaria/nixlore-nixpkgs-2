From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nix-output-monitor: 1.1.3.0 -> 2.0.0.0
Date: Sat, 15 Oct 2022 13:30:47 +0000
Message-ID: <196137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196137
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Changelog

### Highlights:

* **New ways to use nom**, via different aliases and options. Have a look at the README for new usage or just try `nom build`, `nom develop` or `nom-build` …
* **Full support for new-style nix commands like `nix build`** and therefor also flakes.
* Support for parsing the nix "internal-json" log format. This gives us much more information.
* The output has been massively reworked to accommodate the new information available from json output. This includes:
  * Running downloads/uploads
  * Show current build phase (only possible for local builds).
  * Remote builders are displayed more economically
  * Build summaries have been reworked to be less overwhelming
  * Log output is prefixed with build job names.
* Massive internal refactoring with significant performance improvements and less flickering.

### Further changes:

* The algorithm to layout the rendering tree has been improved.
* Improved build name display and show build platform if different from our platform.
* Better error reporting.
* Pause build time counter while system is suspended.
* Fixed a color flickering issue in the dependency graph (thx @alyssais).
* Removed some weird operators. (thx @blackheaven heaven)
* The old nom-build wrapper is obsolete and has been removed.
* Updated to use ghc 9.2 with corresponding features like GHC2021 and RecordDotSyntax.
* Added benchmarking and profiling scripts, to monitor performance.
* Most performance improvements came from replacing aeson with json-hermes.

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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/196137
base-commit: b4b0b7d41ba174a4432d39c3a497204fca605c41
