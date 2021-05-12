From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.qfenter: init at 2020-10-09
Date: Wed, 12 May 2021 11:28:55 +0000
Message-ID: <122704.c839696301@nixpkgs.nixlore.dev>
In-Reply-To: <122704@nixpkgs.nixlore.dev>
References: <122704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122704#issuecomment-839696301
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122704` at 0326ec60 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- vimPlugins.barbar-nvim <https://gist.github.com/8ee42af88a2c8f2232c1f9b57bb1edb4>
- vimPlugins.vim-clap <https://gist.github.com/008e93ee5b621d77ebc567f11f0d1b02>

  26 packages built successfully:

- spacevim
- vimPlugins.Coqtail
- vimPlugins.LeaderF
- vimPlugins.QFEnter
- vimPlugins.chadtree
- vimPlugins.completion-treesitter
- vimPlugins.context_filetype-vim
- vimPlugins.echodoc-vim
- vimPlugins.gruvbox-nvim
- vimPlugins.lsp-trouble-nvim
- vimPlugins.lualine-nvim
- vimPlugins.nvim-autopairs
- vimPlugins.nvim-hlslens
- vimPlugins.nvim-toggleterm-lua
- vimPlugins.nvim-treesitter
- vimPlugins.nvim-treesitter-textobjects
- vimPlugins.telescope-frecency-nvim
- vimPlugins.telescope-fzf-writer-nvim
- vimPlugins.telescope-fzy-native-nvim
- vimPlugins.telescope-nvim
- vimPlugins.telescope-symbols-nvim
- vimPlugins.telescope-z-nvim
- vimPlugins.vim-matchup
- vimPlugins.vimspector
- vimPlugins.which-key-nvim
- vimPlugins.zig-vim

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/misc/vim-plugins/build-vim-plugin.nix:28:14:
```
   |
28 |       inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/misc/vim-plugins/build-vim-plugin.nix:28:14:
```
   |
28 |       inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 122704` at 0326ec60 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- vimPlugins.vim-clap <https://gist.github.com/e1ae24df6c787f931f05f4f537f53e2e>

  2 packages built successfully:

- spacevim
- vimPlugins.telescope-fzy-native-nvim

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/misc/vim-plugins/build-vim-plugin.nix:28:14:
```
   |
28 |       inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/misc/vim-plugins/build-vim-plugin.nix:28:14:
```
   |
28 |       inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
