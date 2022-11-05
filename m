From: "BeneSim" <BeneSim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] photoprism: init at 221102-905925b4d
Date: Sat, 05 Nov 2022 10:34:13 +0000
Message-ID: <199674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199674
X-GitHub-Login: BeneSim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Photoprism is a server-based application for browsing, organizing, and sharing your personal photo collection.

Most of this work was done by @Misterio77 and @newAM. I fixed the issues introduced by https://github.com/NixOS/nixpkgs/pull/170953/commits/7757aef5b01cf01c3e6abbaaf3af134f18c02e18 that rendered the derivation unbuildable for me.
In addition i added/improved the following:

- Updated to 221102-905925b4d
- Assets are now stored under `$out/share/photoprism`
- Binary is wrapped with environment variables that point to the runtime dependencies (Maybe there is some room for discussion here. Most, if not all of them are optional dependencies. I guess some are event redundant like darktable and rawtherapee)
- Version is now also included in the binary (instead of default `develop` when running `photoprism --version`)
- Stripped debug information from the binary

Currently runs in a nixos container on my storage server as a simple systemd service. Haven't looked at the module that has been developed in the previous PR, would use that as a base for a new PR once this one has been merged.

Fixes #96043 Supersedes #170953

It's my first contribution so any help would be really appreciated :)

Note: I ran `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` where one derivation failed (flexoptix-app) getting the AppImage failed with a `404`.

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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/199674
base-commit: 8993cc730d11148ef59e84a8f15f94f688e1bfd1
