From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.gruvbox-nvim: init at 2021-04-23
Date: Sun, 25 Apr 2021 20:07:35 +0000
Message-ID: <120629.c826382327@nixpkgs.nixlore.dev>
In-Reply-To: <120629@nixpkgs.nixlore.dev>
References: <120629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120629#issuecomment-826382327
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120629` at 1f7f1954 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- vimPlugins.vim-clap <https://gist.github.com/e6fb517e4e5ab542674df74699ee1b8e>

  2 packages built successfully:

- spacevim
- vimPlugins.vim-hexokinase

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/misc/vim-plugins/build-vim-plugin.nix:28:14:
```
   |
28 |       inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/misc/vim-plugins/build-vim-plugin.nix:28:14:
```
   |
28 |       inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 120629` at 1f7f1954 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- vimPlugins.vim-clap <https://gist.github.com/f019321fd6fee69a68720989f6d6e345>

  24 packages built successfully:

- spacevim
- vimPlugins.Coqtail
- vimPlugins.aniseed
- vimPlugins.chadtree
- vimPlugins.conjure
- vimPlugins.defx-nvim
- vimPlugins.deoplete-fish
- vimPlugins.deoplete-khard
- vimPlugins.deoplete-nvim
- vimPlugins.galaxyline-nvim
- vimPlugins.gitsigns-nvim
- vimPlugins.gruvbox-nvim
- vimPlugins.lspsaga-nvim
- vimPlugins.neogit
- vimPlugins.nvim-bqf
- vimPlugins.nvim-hlslens
- vimPlugins.nvim-treesitter
- vimPlugins.packer-nvim
- vimPlugins.plenary-nvim
- vimPlugins.ranger-vim
- vimPlugins.vim-go
- vimPlugins.vim-hexokinase
- vimPlugins.vim-matchup
- vimPlugins.vimoutliner

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/misc/vim-plugins/build-vim-plugin.nix:28:14:
```
   |
28 |       inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/misc/vim-plugins/build-vim-plugin.nix:28:14:
```
   |
28 |       inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
