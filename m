From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nodePackages: cleanup overrides and add meta.mainProgram to many packages
Date: Fri, 06 May 2022 21:17:39 +0000
Message-ID: <171863.rc867221681@nixpkgs.nixlore.dev>
In-Reply-To: <171863.patch.31673e9aeea9@nixpkgs.nixlore.dev>
References: <171863@nixpkgs.nixlore.dev> <171863.patch.31673e9aeea9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171863#discussion_r867221681
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -40,11 +39,12 @@ let
> [...]
>              --set PUPPETEER_EXECUTABLE_PATH ${pkgs.chromium}/bin/chromium
>        '';
> -    };
> +      meta = oldAttrs.meta // { platforms = pkgs.lib.platforms.linux; };
> +    });
>  
> -    bitwarden-cli = super."@bitwarden/cli".override (drv: {
> -      name = "bitwarden-cli-${drv.version}";

This is the change that caused the single rebuild.
