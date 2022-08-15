From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] neovim: pass packpath via --cmd
Date: Mon, 15 Aug 2022 14:00:48 +0000
Message-ID: <184364.rc945772144@nixpkgs.nixlore.dev>
In-Reply-To: <184364.patch.cc0ff183c6af@nixpkgs.nixlore.dev>
References: <184364@nixpkgs.nixlore.dev> <184364.patch.cc0ff183c6af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184364#discussion_r945772144
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
> @@ -54,25 +49,20 @@ let
> [...]
> -      pluginConfig = p:
> -        if (p.config or "") != "" then ''
> -          " ${p.plugin.pname or p.plugin.name} {{{
> -          ${p.config}
> -          " }}}
> -        '' else "";
>  
> -      pluginRc = lib.concatMapStrings pluginConfig pluginsNormalized;

Removing this causes issues when you specify plugin configs as single-line strings such as:

```
{
  plugin = vim-autoswap;
  config = "let g:autoswap_detect_tmux = 1";
}
```
