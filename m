From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] neovim: pass packpath via --cmd
Date: Mon, 15 Aug 2022 21:49:53 +0000
Message-ID: <184364.rc946157682@nixpkgs.nixlore.dev>
In-Reply-To: <184364.rc945772144@nixpkgs.nixlore.dev>
References: <184364@nixpkgs.nixlore.dev> <184364.rc945772144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184364#discussion_r946157682
X-GitHub-Login: teto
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

I removed pluginConfig because it assumed viml (customRc could be lua) + it was (my) opiniated choice and I thought  It's best to let users handle that the way they want (they should implement/call pluginConfig themselves).
The case with oneliners in the config is indeed not tested (and should be tested with several plugins) and is a regression. If you already have a fix, please submit, I can add the test.
