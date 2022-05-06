From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] nodePackages: cleanup overrides and add meta.mainProgram to many packages
Date: Fri, 06 May 2022 21:09:14 +0000
Message-ID: <171863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171863
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Continuing on my adventure to get `nix run` working with more packages in `nixpkgs` (previously #171602), my hacky script identified a bunch of packages in `nodePackages` that were candidates for adding `meta.mainProgram`,  but it couldn't automatically add it due their auto-generated nature. So I went ahead and added them as overrides (2c274c6d28efb56c45c31cc6abd409ef5750e386). I tested them all to make sure they work.

However, I quickly got frustrated by being unsure where to add them, so I went ahead and sorted all the overrides first (4c8844135df26370dde8cceeddca08ece3ba4be3). While doing so, I noticed that there wasn't any consistency between the use of `override` vs `overrideAttrs`, the argument name of in function passed to them (`oldAttrs` vs `attrs` vs `drv`), and that when adding/overriding `meta` it was done in such a way that the old attributes weren't being preserved (as well as fixing a few other small errors). So I went ahead and fixed all of that as well (0b157fcf8fd62add66b0d60d37466b01932358de).

###### Things done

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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/171863
base-commit: 3d4109f3a4028d027276719f4ca23d39bc1ef904
