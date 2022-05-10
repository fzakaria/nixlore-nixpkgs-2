From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nodePackages: cleanup overrides and add meta.mainProgram to many packages
Date: Tue, 10 May 2022 22:41:58 +0000
Message-ID: <171863.rc869732089@nixpkgs.nixlore.dev>
In-Reply-To: <171863.patch.31673e9aeea9@nixpkgs.nixlore.dev>
References: <171863@nixpkgs.nixlore.dev> <171863.patch.31673e9aeea9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171863#discussion_r869732089
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -40,11 +39,12 @@ let
> [...]
> +      meta = oldAttrs.meta // { platforms = pkgs.lib.platforms.linux; };
> +    });
>  
> -    bitwarden-cli = super."@bitwarden/cli".override (drv: {
> -      name = "bitwarden-cli-${drv.version}";
> -      meta.mainProgram = "bw";
> +    bitwarden-cli = super."@bitwarden/cli".override (oldAttrs: {
> +      name = "bitwarden-cli";

Can we use pname here?
