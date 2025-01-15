From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Wed, 15 Jan 2025 15:48:04 +0000
Message-ID: <234651.rc1916894440@nixpkgs.nixlore.dev>
In-Reply-To: <234651.rc1916806029@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.rc1916806029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1916894440
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -730,4 +732,198 @@ rec {
> [...]
> +    :::
> +  */
> +  extendMkDerivation =
> +    {
> +      transformDrv ? id,
> +      inheritFunctionArgs ? true,
> +    }:
> +    mkDerivationBase: attrsOverlay:

> As a matter of function design, I'm interested in why you chose to have the `transformDrv` and `inheritFunctionArgs` be part of an initial attrset argument and not the `mkDerivationBase` and `attrsOverlay` as well.

There's originally no `transformDrv` and `inheritFunctionArgs`, so the positional arguments makes perfect sense.

It makes sense to place the base build helper inside the attribute set and make it parallel to the other two options. However, specifying the overlay in the attribute set would introduce an extra indentation to a large block of code, so I'm unsure if it's a good idea.
