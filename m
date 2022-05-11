From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nodePackages: cleanup overrides and add meta.mainProgram to many packages
Date: Wed, 11 May 2022 00:13:25 +0000
Message-ID: <171863.rc869769490@nixpkgs.nixlore.dev>
In-Reply-To: <171863.rc869726787@nixpkgs.nixlore.dev>
References: <171863@nixpkgs.nixlore.dev> <171863.rc869726787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171863#discussion_r869769490
X-GitHub-Login: malob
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

I don't understand it either. This was the original (all I did was change `drv` to `oldAttrs` put it all on one line):

```nix
    epgstation = super."epgstation-../../applications/video/epgstation".override (drv: {
      meta = drv.meta // {
        platforms = pkgs.lib.platforms.none;
      };
    });
```
