From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Wed, 15 Jan 2025 17:13:31 +0000
Message-ID: <234651.rc1917049121@nixpkgs.nixlore.dev>
In-Reply-To: <234651.rc1916806029@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.rc1916806029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1917049121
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

But the second example isn't how `nixfmt` formats it. It's substantially shorter.

```
{ lib, stdenv }:

lib.extendMkDerivation {
  constructDrv = stdenv.mkDerivation;
  inheritFunctionArgs = true;
  transformDrv = lib.id;
  extendDrv =
    finalAttrs:
    {
      preferLocalBuild ? true,
      allowSubstitute ? false,
      ...
    }:
    {
      inherit preferLocalBuild allowSubstitute;
    };
}
```

Most of the vertical space is taken up with the `extendDrv` argument in both cases, but I don't see a negative effect in indentation from naming it. What do you think?
