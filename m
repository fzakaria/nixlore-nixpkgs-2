From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/system-path: convert environment.systemPackages to an attrset
Date: Wed, 20 Sep 2023 12:02:53 +0000
Message-ID: <255086.rc1331526524@nixpkgs.nixlore.dev>
In-Reply-To: <255086.rc1327329898@nixpkgs.nixlore.dev>
References: <255086@nixpkgs.nixlore.dev> <255086.rc1327329898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255086#discussion_r1331526524
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
> @@ -7,6 +7,97 @@ with lib;
> [...]
> +      drvToAttrsFolder = acc: drv: lib.recursiveUpdate acc (drvToAttrs drv);
> +
> +      pkgsToAttrs = lib.foldl' drvToAttrsFolder {};
> +    in
> +    types.coercedTo
> +      (types.listOf types.package)
> +      pkgsToAttrs
> +      (types.coercedTo

> I might have been unclear with my suggestion. I meant to construct the type as
> 
> ```nix
> coercedTo
>   (listOf package)
>   pkgsToAttrs
>   (attrsOf t)
> ```
> 
> where `t` is the logic below, except treating a single package at a time.
> 
> The issue you're describing seems to be about `pkgsToAttrs`, which I didn't mean to touch.

I think we're talking about the same thing, but what you're proposing doesn't really work well.

So what you're proposing is something like this:
```nix
coercedTo
  (listOf package)
  pkgsToAttrs
  (attrsOf (coercedTo
    package
    packageToStructuredAttrs
    (submodule { ... })
  ))
```

The problem is that in this case when we write
```nix
environment.systemPackages = { inherit (pkgs) hello; };
```
We get as attribute name `"hello"`, but when we convert from the list of packages, we get the full `name` attribute (or the drv hash or whatever we choose for it, but usually not the attribute name of the package in `pkgs`).
And so we cannot override between these two because the attribute names are inconsistent. And since our coercion function is only acting on the values of the attribute sets, and not on the sets themselves, we cannot change the attribute names.

So in this case we cannot have the same attribute name in the final attribute set for
`systemPackages = [ pkgs.hello ];` and `systemPackages = { inherit (pkgs) hello; }`.

The big difference with the current implementation, is that when we have
```nix
coercedTo
  (listOf package)
  pkgsToAttrs
  (coercedTo
    (attrsOf package)
    packagesToStructuredAttrs
    (attrsOf (submodule { ... }))
  )
```
we can change the attribute names in `packagesToStructuredAttrs`, since we are converting one attrset into another.
