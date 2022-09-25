From: "wentam" <wentam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] proycon-wayout: init at 0.1.3
Date: Sun, 25 Sep 2022 10:33:11 +0000
Message-ID: <192871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192871
X-GitHub-Login: wentam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Adds [~proycon/wayout](https://git.sr.ht/~proycon/wayout). From [sxmo-nix](https://github.com/wentam/sxmo-nix). This is a dependency of [sxmo](https://sxmo.org/).

Note: the binary has been renamed from 'wayout' to 'proycon-wayout' to avoid a conflict with the [existing wayout package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/wayland/wayout/default.nix).

This shouldn't pose any issues for sxmo down the road as an sxmo package can [use an alias](https://github.com/wentam/sxmo-nix/blob/d62e1ab6733b7bb6d29edadb28676c34d51d0c2e/pkgs/sxmo-utils/004-aliases.patch#L17) to select the correct wayout.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux (both native and x86_64->aarch64 cross-compile tested)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/192871
base-commit: 5b75f0bc13a6bcb0205b1fa15572e33658ce2541
