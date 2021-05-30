From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] luajit: fix stack corruption with pcall
Date: Sun, 30 May 2021 13:30:49 +0000
Message-ID: <124959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124959
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fix stack corruption with pcalls introduced by #124110
Upstream issue: https://github.com/LuaJIT/LuaJIT/issues/704

I believe this will solve neovim issue: https://github.com/neovim/neovim/issues/14246

In luajit 2.0 issue is not triggered, but it is there, so I've updated it together with 2.1.

*luajit_2_0*

https://github.com/LuaJIT/LuaJIT/compare/44684fa71d8af6fa8b3051c7d763bbfdcf7915d7...c2cfa04231785116d9d198462830f41ef94147c0

*luajit_2_1*
https://github.com/LuaJIT/LuaJIT/compare/5783ba1bf73c53ca56e64ed0c462c62224f0393c...839fb5bd72341d8e67b6cfc2053e2acffdb75567

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124959
base-commit: 83c102f66c3ee9252cf012b9a9c85c6f953f7cf3
