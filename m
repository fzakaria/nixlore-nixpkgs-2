From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] {vimPlugins,luaPackages}: update
Date: Tue, 07 Dec 2021 10:43:09 +0000
Message-ID: <149330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149330
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This PR changes `pluginupdate.py` to fetch from `HEAD` instead of `master`. Thus we always use the default branch. No need to special handle of `master`, `main`, `trunk` and etc.

This affects `vimPlugins`, `luaPackages` and `kakounePlugins`. But in `kakounePlugins`, some repo URLs are dead, so I don't touch them here.
cc @vrthra @eraserhd @Flakebi for checking `kakounePlugins` maybe after this PR.

Replace #148265

###### Things done

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- lua52Packages.gitsigns-nvim
- lua53Packages.gitsigns-nvim

  143 packages built:

- lua51Packages.gitsigns-nvim
- lua51Packages.inspect
- lua51Packages.ldbus
- lua51Packages.lua-lsp
- lua51Packages.lua-resty-jwt
- lua51Packages.lua-resty-openidc
- lua51Packages.lua-resty-openssl
- lua51Packages.lualogging
- lua51Packages.plenary-nvim
- lua52Packages.inspect
- lua52Packages.ldbus
- lua52Packages.lua-lsp
- lua52Packages.lua-resty-jwt
- lua52Packages.lua-resty-openidc
- lua52Packages.lua-resty-openssl
- lua52Packages.lualogging
- lua52Packages.plenary-nvim
- lua53Packages.inspect
- lua53Packages.ldbus
- lua53Packages.lua-lsp
- lua53Packages.lua-resty-jwt
- lua53Packages.lua-resty-openidc
- lua53Packages.lua-resty-openssl
- lua53Packages.lualogging
- lua53Packages.plenary-nvim
- luajitPackages.gitsigns-nvim
- luajitPackages.inspect
- luajitPackages.ldbus
- luajitPackages.lua-lsp
- luajitPackages.lua-resty-jwt
- luajitPackages.lua-resty-openidc
- luajitPackages.lua-resty-openssl
- luajitPackages.lualogging
- luajitPackages.plenary-nvim
- spacevim
- vimPlugins.LeaderF
- vimPlugins.NrrwRgn
- vimPlugins.Recover-vim
- vimPlugins.SchemaStore-nvim
- vimPlugins.YouCompleteMe
- vimPlugins.aerial-nvim
- vimPlugins.asyncomplete-vim
- vimPlugins.auto-session
- vimPlugins.awesome-vim-colorschemes
- vimPlugins.chadtree
- vimPlugins.cmp-path
- vimPlugins.cmp-treesitter
- vimPlugins.cmp_luasnip
- vimPlugins.colorbuddy-nvim
- vimPlugins.comment-nvim
- vimPlugins.completion-treesitter
- vimPlugins.crates-nvim
- vimPlugins.ctrlp-vim
- vimPlugins.defx-nvim
- vimPlugins.diffview-nvim
- vimPlugins.emmet-vim
- vimPlugins.friendly-snippets
- vimPlugins.gitsigns-nvim
- vimPlugins.harpoon
- vimPlugins.hop-nvim
- vimPlugins.kommentary
- vimPlugins.lean-nvim
- vimPlugins.lexima-vim
- vimPlugins.lightspeed-nvim
- vimPlugins.lir-nvim
- vimPlugins.lsp_signature-nvim
- vimPlugins.lspkind-nvim
- vimPlugins.lualine-nvim
- vimPlugins.luasnip
- vimPlugins.luatab-nvim
- vimPlugins.mkdx
- vimPlugins.neogit
- vimPlugins.neovim-ayu
- vimPlugins.neuron-nvim
- vimPlugins.nightfox-nvim
- vimPlugins.nnn-vim
- vimPlugins.nord-nvim
- vimPlugins.nui-nvim
- vimPlugins.null-ls-nvim
- vimPlugins.nvim-autopairs
- vimPlugins.nvim-base16
- vimPlugins.nvim-bqf
- vimPlugins.nvim-cmp
- vimPlugins.nvim-dap
- vimPlugins.nvim-dap-ui
- vimPlugins.nvim-dap-virtual-text
- vimPlugins.nvim-gdb
- vimPlugins.nvim-hlslens
- vimPlugins.nvim-jdtls
- vimPlugins.nvim-jqx
- vimPlugins.nvim-lint
- vimPlugins.nvim-lsp-ts-utils
- vimPlugins.nvim-lspconfig
- vimPlugins.nvim-metals
- vimPlugins.nvim-nonicons
- vimPlugins.nvim-notify
- vimPlugins.nvim-scrollview
- vimPlugins.nvim-solarized-lua
- vimPlugins.nvim-spectre
- vimPlugins.nvim-tree-lua
- vimPlugins.nvim-treesitter
- vimPlugins.nvim-treesitter-textobjects
- vimPlugins.nvim-web-devicons
- vimPlugins.orgmode
- vimPlugins.packer-nvim
- vimPlugins.plenary-nvim
- vimPlugins.purescript-vim
- vimPlugins.python-mode
- vimPlugins.refactoring-nvim
- vimPlugins.rnvimr
- vimPlugins.rust-tools-nvim
- vimPlugins.stabilize-nvim
- vimPlugins.telescope-cheat-nvim
- vimPlugins.telescope-frecency-nvim
- vimPlugins.telescope-fzf-native-nvim
- vimPlugins.telescope-fzf-writer-nvim
- vimPlugins.telescope-fzy-native-nvim
- vimPlugins.telescope-nvim
- vimPlugins.telescope-symbols-nvim
- vimPlugins.telescope-z-nvim
- vimPlugins.todo-comments-nvim
- vimPlugins.tokyonight-nvim
- vimPlugins.trouble-nvim
- vimPlugins.vim-airline
- vimPlugins.vim-clang-format
- vimPlugins.vim-clap
- vimPlugins.vim-dispatch
- vimPlugins.vim-fugitive
- vimPlugins.vim-numbertoggle
- vimPlugins.vim-plug
- vimPlugins.vim-projectionist
- vimPlugins.vim-prosession
- vimPlugins.vim-sleuth
- vimPlugins.vim-startuptime
- vimPlugins.vim-table-mode
- vimPlugins.vim-themis
- vimPlugins.vim-toml
- vimPlugins.vim-tpipeline
- vimPlugins.vim-ultest
- vimPlugins.vim-wakatime
- vimPlugins.vimade
- vimPlugins.vimspector
- vimPlugins.vimtex

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Tested, as applicable:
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
GitHub: https://github.com/NixOS/nixpkgs/pull/149330
base-commit: ebb7f07eec7dc57fc14acdc0b8206b4d4fe1da07
