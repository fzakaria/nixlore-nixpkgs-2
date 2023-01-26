From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] obs-gstreamer: 0.3.5 -> 0.4.0; obs-vaapi: init at 0.1.0
Date: Thu, 26 Jan 2023 20:52:08 +0000
Message-ID: <212836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212836
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

The VA-API portions of `obs-gstreamer` were split to their own `obs-vaapi` plugin.

Remaining changelog can be seen at: https://github.com/fzwoch/obs-gstreamer/releases/tag/v0.4.0

###### Things done

Tested each plugin individually, and both of them, screenshots at the end.

- Built on platform(s)
  - [X] x86_64-linux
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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

###### Screenshots

- Without these plugins:
![without-plugins](https://user-images.githubusercontent.com/1368952/214947464-1b271673-d376-4471-be51-670cb6c16f7f.png)

- Only vaapi:
![obs-vaapi](https://user-images.githubusercontent.com/1368952/214947332-efbd8a3a-c60e-4f88-944d-4ff0be19190e.png)

- Only gstreamer:
![obs-gstreamer](https://user-images.githubusercontent.com/1368952/214947823-ad652c89-cff6-4ae3-91e7-8926b531beff.png)

- Both plugins:
![both](https://user-images.githubusercontent.com/1368952/214947864-d0a7c4ea-7a09-4bc1-8756-e1577bdeb080.png)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/212836
base-commit: 04dda0c57d831640b70c653938ca571f95f757b6
