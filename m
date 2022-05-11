From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nodePackages: cleanup overrides and add meta.mainProgram to many packages
Date: Wed, 11 May 2022 00:28:22 +0000
Message-ID: <171863.rc869774519@nixpkgs.nixlore.dev>
In-Reply-To: <171863.rc869732348@nixpkgs.nixlore.dev>
References: <171863@nixpkgs.nixlore.dev> <171863.rc869732348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171863#discussion_r869774519
X-GitHub-Login: malob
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

Honestly I don't understand the subtleties when it comes to using `override` vs `overrideAttrs`, e.g., I was surprised to see `override` being passed a function as an argument, as opposed to an attribute set, in this file.

As far as I can tell this change doesn't produce any meaningful difference to the derivation. `nixpkgs-review` doesn't notice any change that would have it try and rebuild the package, and the package builds and runs fine on my system.
