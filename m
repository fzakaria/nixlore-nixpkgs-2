From: "cillynder" <cillynder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tree-sitter: replace hyphens with underscores in .withPlugins
Date: Wed, 01 Sep 2021 10:58:06 +0000
Message-ID: <136367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136367
X-GitHub-Login: cillynder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
nvim-treesitter loads grammars based on a [list of names](https://github.com/nvim-treesitter/nvim-treesitter/blob/9446ff4aa4e81e85ca8c7c87d7d6441a0b93752f/lua/nvim-treesitter/parsers.lua).

It seems that they use underscores instead of hyphens. Because of this, in Nix, nvim-treesitter would fail to recognise any grammar that has a hyphen in them. Currently, only 2 grammars appear to be affected by this issue:
- tree-sitter-c-sharp
- tree-sitter-embedded-template

This PR will replace the linked grammars' hyphens with underscores instead, allowing nvim-treesitter to load the grammars.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/136367
base-commit: ed48b359914cbc2b39c213b4814030125ef6d8e4
