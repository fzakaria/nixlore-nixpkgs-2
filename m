From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Tue, 04 Jul 2023 19:32:13 +0000
Message-ID: <234651.rc1252306492@nixpkgs.nixlore.dev>
In-Reply-To: <234651.patch.2439ead79150@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.patch.2439ead79150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1252306492
X-GitHub-Login: roberth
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

The interaction with `.override` isn't covered here.

(So also needs tests)
