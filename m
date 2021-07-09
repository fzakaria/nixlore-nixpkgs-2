From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nheko Matrix client with with Spaces support
Date: Fri, 09 Jul 2021 04:38:26 +0000
Message-ID: <129715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129715
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Hacky WIP for the not-yet-released [`nheko`](https://nheko-reborn.github.io/) Matrix desktop client to support a basic form of Matrix spaces.

In case other Matrix users want to try out Spaces with a desktop client that can do E2E encryption.

Not intended to be merged before the next nheko release is out, but it would make sense to already start addressing the WIP issues, some of which will benefit from fixing upstream issues _before_ that next release.

This just compiles the latest git version and applies small changes to make the compile errors go away. Many of them should be upstreamed / fixed more properly, but I don't have time right now. This will be relevant when the next version of `nheko` is released.

## Usage instructions

* You will need to wipe your local profile (`mv ~/.local/share/nheko ~/.local/share/nheko.moved`) because the version isn't properly backwards compatible with the release version. Wiithout this, Spaces won't appear on the left, and the stdout/stderr will show some lmdb incompatibility errors.

## TODO

* [ ] Fix the ugly hacks / upstream proper fixes, like the `CMakeList.txt` boost dependency declaration.
  * You can see what's wrong by commenting out the ugly hacks.
* [ ] Regarget against `master` instead of `release-21.05`.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

FYI maintainers @ekleog @fpletz

---
GitHub: https://github.com/NixOS/nixpkgs/pull/129715
base-commit: 605634580515f6093d56c69165f67b5c6ad37be9
