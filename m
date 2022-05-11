From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nodePackages: cleanup overrides and add meta.mainProgram to many packages
Date: Wed, 11 May 2022 16:39:19 +0000
Message-ID: <171863.rc870532872@nixpkgs.nixlore.dev>
In-Reply-To: <171863.rc869726787@nixpkgs.nixlore.dev>
References: <171863@nixpkgs.nixlore.dev> <171863.rc869726787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171863#discussion_r870532872
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -67,38 +67,34 @@ let
> [...]
>      # NOTE: this is a stub package to fetch npm dependencies for
>      # ../../applications/video/epgstation
> -    epgstation = super."epgstation-../../applications/video/epgstation".override (drv: {
> -      meta = drv.meta // {
> -        platforms = pkgs.lib.platforms.none;
> -      };
> +    epgstation = super."epgstation-../../applications/video/epgstation".override (oldAttrs: {
> +      meta = oldAttrs.meta // { platforms = pkgs.lib.platforms.none; };

Probably related to comment on L102-103
