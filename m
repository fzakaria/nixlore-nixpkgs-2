From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Throw better function-in-list error
Date: Tue, 09 Aug 2022 20:04:19 +0000
Message-ID: <185827.rc941752973@nixpkgs.nixlore.dev>
In-Reply-To: <185827.patch.a817632680a0@nixpkgs.nixlore.dev>
References: <185827@nixpkgs.nixlore.dev> <185827.patch.a817632680a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185827#discussion_r941752973
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -782,11 +783,22 @@ rec {
> [...]
> +
> +    # internal, unstable interface, only used locally
> +    _mergedValueWithContext = parentTypeName:
>        if isDefined then
>          if all (def: type.check def.value) defsFinal then type.merge loc defsFinal
>          else let allInvalid = filter (def: ! type.check def.value) defsFinal;
> -        in throw "A definition for option `${showOption loc}' is not of type `${type.description}'. Definition values:${showDefs allInvalid}"
> +        in if parentTypeName == "listOf" && type.name != "functionTo" && any (def: isFunction def.value) defsFinal

`type.name != "functionTo` isn't general; not supporting `either`, among other things. How about

```nix
type.check (x:
  # We want to know whether functions are ok inside the list.
  # To determine this, we make use of the fact that a check function must only
  # evaluate to weak head normal form. This is already a requirement for making
  # option values as lazy as they need to be.
  # However, if `check` does not satisfy this rule, we don't want to trigger any
  # unexpected errors here that may originate from the weird `check` function,
  # so we make sure that any use of the body returns an appropriate error message
  # that isn't related to our little side quest of figuring out whether functions are ok.
  # This doesn't work for `check` errors resulting from functionArgs processing, but that's
  # ok, because the `check` contract is that it doesn't throw in the first place.
  throw "A definition for option `${showOption loc}' is not of type `${type.description}'. Definition values:${showDefs allInvalid}"
  )
```

The throw expression matches the original throw that is still used by `mergedValue`, so you can DRY that. (EDIT: indeed referring to my own suggestion, which I did not DRY to keep it self-contained)
