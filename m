From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nodePackages: cleanup overrides and add meta.mainProgram to many packages
Date: Tue, 10 May 2022 22:42:38 +0000
Message-ID: <171863.rc869732348@nixpkgs.nixlore.dev>
In-Reply-To: <171863.patch.31673e9aeea9@nixpkgs.nixlore.dev>
References: <171863@nixpkgs.nixlore.dev> <171863.patch.31673e9aeea9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171863#discussion_r869732348
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -382,16 +378,16 @@ let
> [...]
> -      meta.broken = since "10";
> -    };
> +    stf = super.stf.override (oldAttrs: {
> +      meta = oldAttrs.meta // { broken = since "10"; };
> +    });
>  
> -    tailwindcss = super.tailwindcss.overrideAttrs (oldAttrs: {
> +    tailwindcss = super.tailwindcss.override {

Really unsure about this change.
