From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vimPlugins.nvim-treesitter: add tree sitter grammars
Date: Sun, 30 Oct 2022 05:50:24 +0000
Message-ID: <198606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198606
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

If you were running `vimPlugins.nvim-treesitter.withPlugins (_: tree-sitter.allGrammars)`, you would see a lot of errors for tree sitter parsers if you run `:checkhealth`. this is because nvim-treesitter has their own lock file that might be incompatible with the tree-sitter plugins packaged in nixpkgs.

This pr adds `nvim-treesitter.{builtGrammars,withAllGramars}` and changes `nvim-treesitter.withPlugins` to follow the upstream lock file. All these errors are fixed when I switched to `vimPlugins.nvim-treesitter.withAllPlugins` on this branch.

A couple quirks as of right now:
- the naming of the new grammars are different since it is following the upstream (`tree-sitter-nix` -> `nix`, `tree-sitter-ocaml-interface` -> `ocaml_interface`). that means users won't receive any changes unless they rename it themselves
- the update script is relatively slow and therefore not included in the vim plugins update script (maybe we should?) because sometimes the `vimPlugins: update` commit is just getting reverted anyway. that means we have to manually run `nvim-treesitter/update.py` in addition to `update.py`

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
GitHub: https://github.com/NixOS/nixpkgs/pull/198606
base-commit: cde71397d9ca8bfcc8266e78fd765d1e093900d0
