From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.goto-preview: init at 2021-06-20
Date: Sun, 25 Jul 2021 10:57:04 +0000
Message-ID: <131412.c886183352@nixpkgs.nixlore.dev>
In-Reply-To: <131412@nixpkgs.nixlore.dev>
References: <131412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131412#issuecomment-886183352
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131412` at 3201ed11 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages built successfully:

- spacevim
- tests.vim.test_vim_with_vim_nix
- vimPlugins.chadtree
- vimPlugins.completion-treesitter
- vimPlugins.friendly-snippets
- vimPlugins.goto-preview
- vimPlugins.luasnip
- vimPlugins.nord-nvim
- vimPlugins.nvim-treesitter
- vimPlugins.packer-nvim
- vimPlugins.rust-tools-nvim
- vimPlugins.vimtex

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
