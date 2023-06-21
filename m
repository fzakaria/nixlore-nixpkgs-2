From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] k3s_1_26: 1.26.4+k3s1 -> 1.26.5+k3s1
Date: Wed, 21 Jun 2023 17:36:02 +0000
Message-ID: <239030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239030
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This updates k3s_1_26 to the latest version.

Upstream release notes here: https://github.com/k3s-io/k3s/releases/tag/v1.26.5%2Bk3s1

This also, notably, updates the "update.sh" script to work for both 1.26 and 1.27, so hopefully future updates happen a bit more automatically.

Effectively, this plumbs in a minor version and uses grep to filter down tags when looking for updates.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests)
  - `nix build '.#k3s_1_26.tests.multi-node'`
  - `nix build '.#k3s_1_26.tests.single-node'`
  - `nix build '.#k3s_1_27.tests.multi-node'`
  - `nix build '.#k3s_1_27.tests.single-node'`
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/239030
base-commit: 15dba0925ed95aa79b8a264e7d0b7b62041512f0
