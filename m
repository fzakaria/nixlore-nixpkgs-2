From: "aiotter" <aiotter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimUtils.buildVimPlugin: prevent building two times
Date: Wed, 28 Sep 2022 13:34:20 +0000
Message-ID: <192733.c1260924932@nixpkgs.nixlore.dev>
In-Reply-To: <192733@nixpkgs.nixlore.dev>
References: <192733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192733#issuecomment-1260924932
X-GitHub-Login: aiotter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed this problem while building denops.vim plugin.
This plugin needs overriding to prevent building, but after adding `dontBuild = true;` it still builds and errors out.
You can use this to add test for this PR.
```nix
{ pkgs ? import <nixpkgs> { } }:

(
  pkgs.vimUtils.buildVimPlugin {
    name = "denops-vim";
    src = pkgs.fetchFromGitHub {
      owner = "vim-denops";
      repo = "denops.vim";
      rev = "d7db28587bb281f9fcf56d4986e313025e250295";
      hash = "sha256-FvFjxav8BD4hzRSyw14BiskkXCBc3o3VCH25fpfSd2Y=";
    };
  }
).overrideAttrs (old: {
  dontBuild = true;
  patchPhase = ''
    sed -i "s%call s:define('denops#deno', 'deno')%call s:define('denops#deno', '${pkgs.deno}/bin/deno')%" autoload/denops.vim
  '';
  buildInputs = [ pkgs.deno ];
})
```
This derivation fails to build because of `1 dependencies of derivation '/nix/store/***-vimplugin-denops-vim.drv'`, which is the original derivation from `vimUtils.buildVimPlugin` without override.
