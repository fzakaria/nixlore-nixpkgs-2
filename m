From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] LuaJIT: bump, fix issue with `pcall` on `aarch64-darwin`
Date: Wed, 25 Aug 2021 13:50:53 +0000
Message-ID: <135672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135672
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

**Make `aarch64-darwin` work with upstream luajit**

Actual issue is that `pcall` doesn't work when unwind external is enabled, for more details see upstream issue: https://github.com/LuaJIT/LuaJIT/issues/698
* patch Makefile to disable unwind external only on `aarch64-darwin`
* openresty luajit flavor is not needed (revert #134791 ) - I don't see reason for keeping it
* make neovim to use plain luajit

I don't have `aarch64-darwin` but I have good friends who have it :) thx @zuigon for testing:
```
λ nix-build -A luajit.pkgs.cjson
/nix/store/i9csarm458qm268qy6hzjy7iqyvqnpq1-luajit-2.1.0-2021-08-12-lua-cjson-2.1.0.6-1
λ nix-build -A luajit_2_1
/nix/store/fi6hramx8ajfic5snjn1g54ngxkcgahv-luajit-2.1.0-2021-08-12
λ ./result/bin/luajit -v
LuaJIT 2.1.0-beta3 -- Copyright (C) 2005-2021 Mike Pall. https://luajit.org/
λ echo "pcall(require, 'nope'); print('ok')" | ./result/bin/luajit
ok
```
**Bump luajit 2.0 & 2.1**

*luajit_2_0*
https://github.com/LuaJIT/LuaJIT/compare/98f95f69180d48ce49289d6428b46a9ccdd67a46...3a654999c6f00de4cb9e61232d23579442e544a0

Nothing dangerous, just some fixes.

*luajit_2_1*
https://github.com/LuaJIT/LuaJIT/compare/e957737650e060d5bf1c2909b741cc3dffe073ac...8ff09d9f5ad5b037926be2a50dc32b681c5e7597

Fixes and more string buffer changes.

cc @gpanders @rvolosatovs @vcunat

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/135672
base-commit: 612a8fa189dd1a9499d1c12d2b0d0bc3cf5b8969
