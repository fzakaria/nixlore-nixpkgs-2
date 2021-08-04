From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.neoscroll-nvim: init at 2021-07-23
Date: Wed, 04 Aug 2021 07:38:00 +0000
Message-ID: <132609.c892437364@nixpkgs.nixlore.dev>
In-Reply-To: <132609@nixpkgs.nixlore.dev>
References: <132609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132609#issuecomment-892437364
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132609` at d612a2ff run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  16 packages built successfully:

- spacevim
- tests.vim.test_vim_with_vim_nix
- vimPlugins.conjure
- vimPlugins.fastfold
- vimPlugins.friendly-snippets
- vimPlugins.gitsigns-nvim
- vimPlugins.neoscroll-nvim
- vimPlugins.nvim-bufferline-lua
- vimPlugins.nvim-dap-ui
- vimPlugins.nvim-highlite
- vimPlugins.vim-bazel
- vimPlugins.vim-codefmt
- vimPlugins.vim-fireplace
- vimPlugins.vim-maktaba
- vimPlugins.vim-tpipeline
- vimPlugins.vimspector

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
