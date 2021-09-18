From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] Frozen haskellPackages set for 21.05 to ease backporting bug fix releases
Date: Sat, 18 Sep 2021 11:08:36 +0000
Message-ID: <138407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138407
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Idea is to generate a list of constraints from the package set we have at branch-off (in this case quite some time after, which increased the pain associated with it). As a result regenerating `hackage-packages.nix` will only touch the underscore attributes and the cabal file revisions, but not the package versions.

Backporting would then be as easy as:

1. `./maintainers/scripts/haskell/update-hackage.sh --do-commit`
2. `./maintainers/scripts/haskell/regenerate-hackage-packages.sh`
3. Fixing any new eval errors
4. `./maintainers/scripts/haskell/freeze-packages.sh` to freeze all newly added packages
2. Edit the version constraint in `pkgs/development/haskell-modules/configuration-hackage2nix/frozen-packages.yaml`
3. `./maintainers/scripts/haskell/regenerate-hackage-packages.sh`

This is not as polished as it could be possibly, but a lot better than the status quo. I would like to gain some experience with this, so we can start out with such a system for 21.11. I'd prioritize this over pondering if there is a better technical solution for parts of this (maybe dumping the used constraints from `hackage2nix`?).

Documentation will be added to `HACKING.md` on `master` in a separate PR, since `release-21.05` doesn't have this file and backporting it would be an unnecessary painful experience.

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/138407
base-commit: e872581176919f4072cba11825417cf8a1f2ee6a
