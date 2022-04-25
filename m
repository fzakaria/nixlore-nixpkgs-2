From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tree-sitter: update grammars
Date: Mon, 25 Apr 2022 06:15:13 +0000
Message-ID: <170202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170202
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

There are node changes on lua and/or vim parsers, which cause highlight errors with current version of nvim-treesitter in nixpkgs. This update should fix them.

Note that `tree-sitter-toml` is forked under the official organization `tree-sitter` with a few patch commits applied on HEAD. Thus I switch it to the patched one. Tested to work well.

Before this PR:
- Opening a `.vim` file emits an error.
- `:checkhealth nvim-treesitter` shows errors with java, latex and vim parsers.

After this PR:
- `.vim` and inlined lua are highlighted fine.
- `:checkhealth nvim-treesitter` shows no error.

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  30 packages built:

- tree-sitter-grammars.tree-sitter-c-sharp
- tree-sitter-grammars.tree-sitter-clojure
- tree-sitter-grammars.tree-sitter-comment
- tree-sitter-grammars.tree-sitter-devicetree
- tree-sitter-grammars.tree-sitter-elixir
- tree-sitter-grammars.tree-sitter-go
- tree-sitter-grammars.tree-sitter-gomod
- tree-sitter-grammars.tree-sitter-heex
- tree-sitter-grammars.tree-sitter-java
- tree-sitter-grammars.tree-sitter-json
- tree-sitter-grammars.tree-sitter-julia
- tree-sitter-grammars.tree-sitter-latex
- tree-sitter-grammars.tree-sitter-ledger
- tree-sitter-grammars.tree-sitter-llvm
- tree-sitter-grammars.tree-sitter-lua
- tree-sitter-grammars.tree-sitter-markdown
- tree-sitter-grammars.tree-sitter-nix
- tree-sitter-grammars.tree-sitter-org-nvim
- tree-sitter-grammars.tree-sitter-php
- tree-sitter-grammars.tree-sitter-prisma
- tree-sitter-grammars.tree-sitter-r
- tree-sitter-grammars.tree-sitter-scala
- tree-sitter-grammars.tree-sitter-scheme
- tree-sitter-grammars.tree-sitter-supercollider
- tree-sitter-grammars.tree-sitter-svelte
- tree-sitter-grammars.tree-sitter-toml
- tree-sitter-grammars.tree-sitter-tsx
- tree-sitter-grammars.tree-sitter-typescript
- tree-sitter-grammars.tree-sitter-vim
- tree-sitter-grammars.tree-sitter-zig

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested, as applicable:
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
GitHub: https://github.com/NixOS/nixpkgs/pull/170202
base-commit: a5774e76bb8c3145eac524be62375c937143b80c
