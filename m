From: "quentinmit" <quentinmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] xquartz, xorg.xorgserver: Fix broken xquartz package
Date: Wed, 26 Apr 2023 06:27:20 +0000
Message-ID: <228272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228272
X-GitHub-Login: quentinmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

The `xquartz` package has bitrotted and no longer works with the current `xorg.xorgserver` package in multiple ways. Paths have changed, a Nix patch has been dropped, etc.

I've done my best to clean up the `xquartz` package and the `xorg.xorgserver` package to be fully functional again.

Note that `xorg.xorgserver`, despite containing an `XQuartz.app`, is not functional on its own because it needs to know the path of `startx` from the `xinit` package. It can't have `xinit` as a dependency because `xinit` depends on `xorgserver`. So you need to build the `xquartz` package which stitches together `xorgserver` and `xinit`.

The `xquartz-install` script that is provided seems very fragile to me; I updated the paths within it, but I haven't tested it because it seems only designed to work with a `~/.nix-profile`. Let me know if you'd rather just have me remove it and leave it up to the user to install appropriate `LaunchAgents` and `LaunchDaemons`. I could also update it to use `$out` instead of `$NIX_LINK`, but I presume the latter was originally done so that the launchd services would not need to be reloaded when the package is upgraded.

---

Closes #228042.

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/228272
base-commit: ea924e8ec5776ac1a105da31969aa55478cfef31
