From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vimPlugins.lsp_extensions-nvim: init at 2020-09-06
Date: Thu, 24 Sep 2020 17:39:06 +0000
Message-ID: <98667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98667
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
After reading [Neovim and Rust](https://sharksforarms.dev/posts/neovim-rust/) from @sharksforarms, I figured I should try `rust-analyzer` with the new (and unreleased) `nvim-lsp` client.

As noted in the post, type inlay hints require the `lsp_extensions` package.

They seem to work as intended after I rebuild my nvim configuration with the [relevant changes](https://github.com/evanjs/nixos_cfg/commit/99679fe183aa5c122834a3f38d753734c27daffa) required to enable `rust-analyzer` and various settings for such.
![image](https://user-images.githubusercontent.com/1847524/94178016-80d94d00-fe68-11ea-8fbc-e332a96d972b.png)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

___

Result of `nixpkgs-review` [1](https://github.com/Mic92/nixpkgs-review)

  49 packages built:

- vimPlugins.Spacegray-vim
- vimPlugins.Syntastic (vimPlugins.syntastic)
- vimPlugins.Tagbar (vimPlugins.tagbar)
- vimPlugins.YouCompleteMe
- vimPlugins.clang_complete
- vimPlugins.coc-explorer
- vimPlugins.coc-nvim
- vimPlugins.completion-nvim
- vimPlugins.conjure
- vimPlugins.ctrlp (vimPlugins.ctrlp-vim)
- vimPlugins.defx-nvim
- vimPlugins.denite (vimPlugins.denite-nvim)
- vimPlugins.deoplete-khard
- vimPlugins.deoplete-lsp
- vimPlugins.elm-vim
- vimPlugins.fugitive (vimPlugins.vim-fugitive)
- vimPlugins.hoon-vim
- vimPlugins.lsp_extensions-nvim
- vimPlugins.maktaba (vimPlugins.vim-maktaba)
- vimPlugins.neoformat
- vimPlugins.neosnippet-snippets
- vimPlugins.neoterm
- vimPlugins.nerdtree-git-plugin
- vimPlugins.nvim-treesitter
- vimPlugins.polyglot (vimPlugins.vim-polyglot)
- vimPlugins.rust-vim
- vimPlugins.sideways-vim
- vimPlugins.splitjoin-vim
- vimPlugins.tmuxNavigator (vimPlugins.tmux-navigator ,vimPlugins.vim-tmux-navigator)
- vimPlugins.vim-bazel
- vimPlugins.vim-clap
- vimPlugins.vim-codefmt
- vimPlugins.vim-fireplace
- vimPlugins.vim-gista
- vimPlugins.vim-go
- vimPlugins.vim-lsc
- vimPlugins.vim-lsp
- vimPlugins.vim-osc52
- vimPlugins.vim-rooter
- vimPlugins.vim-salve
- vimPlugins.vim-snippets
- vimPlugins.vim-terraform
- vimPlugins.vim-visual-multi
- vimPlugins.vim-vsnip
- vimPlugins.vim-which-key
- vimPlugins.vimspector
- vimPlugins.vimtex
- vimPlugins.vista-vim
- vimPlugins.zig-vim

---
GitHub: https://github.com/NixOS/nixpkgs/pull/98667
base-commit: 3c535791c869e861b24137eb685236def77ba41e
