From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Thu, 14 Dec 2023 09:59:50 +0000
Message-ID: <234651.rc1426497295@nixpkgs.nixlore.dev>
In-Reply-To: <234651.rc1426001885@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.rc1426001885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1426497295
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -404,4 +405,96 @@ rec {
> [...]
> +
> +  /*
> +    Like `extendMkDerivation`, but additionally accepts a function
> +    to be applied to the result derivation.
> +
> +    :::{.note}
> +    The derivation modification function *modify* should take care of
> +    existing attributes that performs overriding (e.g. `<pkg>.overrideAttrs`),

Sorry for my literacy of documentation writing.

`<pkg>.override`, `<pkg>.overrideAttrs`, `<pkg>.overrideDerivation` and `<pkg>.overridePythonAttrs` are examples of "attributes that performs overriding".

To add an attribute that performs overriding to a derivation that already has such kind of attributes, each of the existing ones need to be updated to re-apply the changes to play well with the new attribute. The following shows how it is done in `lib.makeOverridable`,
```nix
{ lib }:
{
  makeOverridable = f: origArgs:
    let
      # ...
      result = ...;
      overrideResult = g: makeOverridable (args: g (f args)) origArgs;
  in
  if builtins.isAttrs result then
    result // lib.optionalAttrs (result?overrideAttrs) {
      overrideAttrs = fdrv: overrideResult (r: (r.overrideAttrs fdrv));
   }
  else ...;
}
```
The `overrideResult` abstraction is introduced in e140d709c43ab25d993c5c78b4e01aee754b49af in #67809.

https://github.com/NixOS/nixpkgs/blob/a4896cb4aab132c0bcc32c5df4440f6d3b7ec5de/lib/customisation.nix#L78-L79

https://github.com/NixOS/nixpkgs/blob/a4896cb4aab132c0bcc32c5df4440f6d3b7ec5de/lib/customisation.nix#L85-L87

#267296 makes `overridePythonAttrs` work together with `overrideAttrs` using similar tricks.

One should change a derivation by overriding as possible, any other ways of attribute updating are deemed to be lost after overriding, unless every existing attributes that perform overriding are taken care of like above. This is why `lib.extendDerivation` is not suitable for packages returned by `stdenv.mkDerivation`. #269785 introduces an alternative that takes care of these attributes.
