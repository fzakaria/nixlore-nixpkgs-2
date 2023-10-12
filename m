From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarvim: init 1.3.0
Date: Thu, 12 Oct 2023 20:26:53 +0000
Message-ID: <257063.c1760320455@nixpkgs.nixlore.dev>
In-Reply-To: <257063@nixpkgs.nixlore.dev>
References: <257063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257063#issuecomment-1760320455
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to bring up some considerations:
* Dependencies for [mason.nvim](https://github.com/williamboman/mason.nvim/blob/cd7835b15f5a4204fc37e0aa739347472121a54c/README.md#requirements): ~~`cargo`~~, `curl`, `gnutar`, `gzip`, ~~`nodejs` (so that `npm` is in the binary path)~~, `unzip`.
* `gnumake` should [also be in the binary path](https://www.lunarvim.org/docs/installation).
* Maybe consider installing `lazygit` as well by default?
* We can do something similar to `neovimRcContent` ([here](https://github.com/NixOS/nixpkgs/blob/266e0f99a483d8e699f32b050c55981fd950de70/pkgs/applications/editors/neovim/wrapper.nix#L33)) by inserting a line [here](https://github.com/LunarVim/LunarVim/blob/15dc5292922b8b6009db645225bfee1f26796a68/lua/lvim/config/init.lua#L69) prior to the post-load hook for the configuration and defining `globalConfig`:
```nix
installPhase = ''
  ...
  echo ${ lib.strings.escapeShellArg globalConfig } > $out/global.lua
  sed -i "/Log:set_level/idofile(\"$out/global.lua\")" $out/lua/lvim/config.init.lua
  ...
''
```
* Similarly, we can replicate `viAlias` and `vimAlias` ([here](https://github.com/NixOS/nixpkgs/blob/266e0f99a483d8e699f32b050c55981fd950de70/pkgs/applications/editors/neovim/wrapper.nix#L97)) as well as adding `nvimAlias`:
```nix
postInstall = lib.optionalString nvimAlias ''
  ln -s $out/bin/lvim $out/bin/nvim
''
+ lib.optionalString viAlias ''
  ln -s $out/bin/lvim $out/bin/vi
''
+ lib.optionalString vimAlias ''
  ln -s $out/bin/lvim $out/bin/vim
'';
```

Thank you! :smile_cat:
