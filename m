From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Wed, 15 Jan 2025 14:58:08 +0000
Message-ID: <234651.rc1916806029@nixpkgs.nixlore.dev>
In-Reply-To: <234651.patch.2439ead79150@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.patch.2439ead79150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1916806029
X-GitHub-Login: philiptaron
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

This is not blocking feedback, just a curious question.

As a matter of function design, I'm interested in why you chose to have the `transformDrv` and `inheritFunctionArgs` be part of an initial attrset argument and not the `mkDerivationBase` and `attrsOverlay` as well.

```suggestion
{
  mkDerivationBase,
  attrsOverlay,
  transformDrv ? id,
  inheritFunctionArgs ? true,
}:
```

The call sites in the docs, tests, and repl all have this "awkwardness" about them where there are `{ }` parameters passed.

Let's look at what `mkLocalDerivation` would look like in this style...

```
mkLocalDerivation = lib.extendMkDerivation {
  mkDerivationBase = pkgs.stdenv.mkDerivation;
  attrsOverlay =
    finalAttrs:
    {
      preferLocalBuild ? true,
      allowSubstitute ? false,
      ...
    }:
    {
      inherit preferLocalBuild allowSubstitute;
    };
};
```

To me, this would suggest that the function argument names could also be improved:

1. `mkDerivationBase` => `constructDrv` (paralleling `transformDrv`) 
2. `attrsOverlay` => `extendDrv` (paralleling `lib.makeExtensible` and this function's name.)
