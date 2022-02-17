From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] automatically add dependencies for vim plugins with a *.rockspec
Date: Thu, 17 Feb 2022 16:44:15 +0000
Message-ID: <160484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160484
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Thee are many neovim plugins that are written in lua, compared to vimscript, it favors using external dependencies (well mostly plenary or nvim-treesitter for now).
This is an attempt to leverage *.rockspec files in these vim plugins to autodeduce dependencies, this updates the vim update plugin so that:
1/ it looks for a rockspec in the source of the plugin
2/ if it detects one, it generates the lua derivation via luarocks2nix
3/ it generates the vim plugin derivation as usual but inherits buildInputs/meta from the lua derivation.

Right now, I've separated the lua plugins from the traditional system to ease updates. One question is if we should instead move these plugins to the luaPackages to maintainers/scripts/luarocks-packages.csv

I use this command to update the lua-generated.nix
```
./pkgs/misc/vim-plugins/update.py --proc=10 --debug DEBUG --input-names ./pkgs/misc/vim-plugins/lua-plugin-names --out ./pkgs/misc/vim-plugins/lua-generated.nix
```
NB: there is some effort to define a (neo)vim plugin format https://github.com/nvim-lua/nvim-package-specification . For now I've added rockspecs to several plugins not sure how it's going to evolve.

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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/160484
base-commit: ff1c57bcfd195310c060a80bf25651ca01f648e1
