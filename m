From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Sat, 21 Oct 2023 08:18:26 +0000
Message-ID: <234651.rc1367688805@nixpkgs.nixlore.dev>
In-Reply-To: <234651.rc1252306492@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.rc1252306492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1367688805
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -306,4 +310,72 @@ rec {
> [...]
> +         -> (AttrSet -> AttrSet -> AttrSet)
> +         -> (((AttrSet -> AttrSet) | AttrSet) -> Derivation)
> +   */
> +  extendMkDerivationModified =
> +    let
> +      # Apply derivation modifiers while taking care of overrideAttrs
> +      applyDrvModifier = modifier: drv: modifier drv // {
> +        overrideAttrs = fdrv: applyDrvModifier modifier (drv.overrideAttrs fdrv);

Oops, I forgot to cover the `.overrideDerivation` attribute.

> The interaction with `.override` isn't covered here.

There is a chance that the result derivation contains the `.override` attribute if the original builder happens to call `callPackage`. In most cases, it will be shadowed by the new `.override` attribute updated when using the new builder to define a package and call it with `callPackage`. I'll get it covered anyway.
