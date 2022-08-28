From: "Hoverbear" <Hoverbear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tree-sitter: Update grammars
Date: Sun, 28 Aug 2022 15:56:34 +0000
Message-ID: <188649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188649
X-GitHub-Login: Hoverbear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This PR updates the grammars as instructed by https://github.com/NixOS/nixpkgs/blob/41beb4852c2ab44aceeb7ffc6aa9df61040ef613/pkgs/development/tools/parsing/tree-sitter/default.nix#L28-L32.

Since the last update, https://github.com/tree-sitter/tree-sitter-ql-dbscheme was created ub the `tree-sitter` organization. This meant that the `tree-sitter.updater.update-all-grammars` script was unable to run without error (it exited 1).

While not all grammars need to be updated, not does tree-sitter need to be updated, there was no defined procedure for updating a single dependency (eg `tree-sitter-lua`).

I sought to update `tree-sitter-lua` in order to resolve a current incompatibility.

> A description of the motivating `tree-sitter-lua` error lies below.

When opening a lua file (such as an `init.lua` for `nvim`) `tree-sitter` throws a query error when calling `tree-sitter-lua`. This issue is described partially here: https://github.com/nvim-treesitter/nvim-treesitter/issues/2295

This is the error:
```
Error detected while processing FileType Autocommands for "*":
Error executing lua callback: ...ed-0.7.2/share/nvim/runtime/lua/vim/treesitter/query.lua:172: query: error at position 23
stack traceback:
        [C]: in function '_ts_parse_query'
        ...ed-0.7.2/share/nvim/runtime/lua/vim/treesitter/query.lua:172: in function 'get_query'
        ...2/share/nvim/runtime/lua/vim/treesitter/languagetree.lua:37: in function 'new'
        ...2/share/nvim/runtime/lua/vim/treesitter/languagetree.lua:212: in function 'add_child'
        ...2/share/nvim/runtime/lua/vim/treesitter/languagetree.lua:144: in function 'parse'
        ...nwrapped-0.7.2/share/nvim/runtime/lua/vim/treesitter.lua:68: in function '_create_parser'
        ...nwrapped-0.7.2/share/nvim/runtime/lua/vim/treesitter.lua:94: in function 'get_parser'
        .../start/nvim-treesitter/lua/nvim-treesitter/highlight.lua:138: in function 'start'
        .../start/nvim-treesitter/lua/nvim-treesitter/highlight.lua:144: in function 'attach'
        ...es/start/nvim-treesitter/lua/nvim-treesitter/configs.lua:477: in function 'attach_module'
        ...es/start/nvim-treesitter/lua/nvim-treesitter/configs.lua:500: in function 'reattach_module'
        ...es/start/nvim-treesitter/lua/nvim-treesitter/configs.lua:109: in function <...es/start/nvim-treesitter/lua/nvim-treesitter/configs.lua:108>
```
I noticed that the latest grammer update (da0058d4a838ce91dced2ae850e7e4f59d435937) happened before the latest release of `tree-sitter-lua` (https://github.com/MunifTanjim/tree-sitter-lua/releases/tag/v0.0.12).

After running this update and the problem has resolved.

You're able to test this problem exactly if you'd like by running:
```bash
git clone https://github.com/Hoverbear-Consulting/flake 
cd flake
nix run .#neovimConfigured packages/neovimConfigured/init.lua
```
To resolve the issue, update the `flake.nix` with the following:
```diff
--- a/flake.nix
+++ b/flake.nix
@@ -2,7 +2,8 @@
   description = "Hoverbear's Flake";
 
   inputs = {
-    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
+    # nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
+    nixpkgs.url = "github:Hoverbear/nixpkgs/treesitter-update-grammars";
     nixos-wsl.url = "github:hoverbear-consulting/NixOS-WSL/master";
     nixos-wsl.inputs.nixpkgs.follows = "nixpkgs";
   };
```
Then try running:
```bash
nix run .#neovimConfigured packages/neovimConfigured/init.lua
```
For me, this fixed the issue.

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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/188649
base-commit: 41beb4852c2ab44aceeb7ffc6aa9df61040ef613
