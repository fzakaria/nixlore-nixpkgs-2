From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: don't lose packageOverrides for native-bignum and integer-simple
Date: Sat, 09 Apr 2022 02:35:03 +0000
Message-ID: <167956.rc846563610@nixpkgs.nixlore.dev>
In-Reply-To: <167956.patch.1be5cae549b0@nixpkgs.nixlore.dev>
References: <167956@nixpkgs.nixlore.dev> <167956.patch.1be5cae549b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167956#discussion_r846563610
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -245,29 +245,43 @@ in {
> [...]
> +            ghc = bh.compiler.native-bignum.${name};
> +            buildHaskellPackages = bh.packages.native-bignum.${name};
> +            overrides =
> +              pkgs.lib.composeExtensions
> +                (oldAttrs.overrides or (_: _: {}))
> +                (_: _: { integer-gmp = null; });
> +          })
> +        );

I refactored this to make it a little easier to see exactly what is going on.

The only non-whitespace change is going from

```nix
      overrides = _self : _super : {
        integer-gmp = null;
      };
```

to

```nix
            overrides =
              pkgs.lib.composeExtensions
                (oldAttrs.overrides or (_: _: {}))
                (_: _: { integer-gmp = null; });
```

With this change, we make sure to keep any old overrides.

This is important because `package.${name}` is going to refer to one of the Haskell package sets.  For instance:

https://github.com/NixOS/nixpkgs/blob/af5b994d79e53709463ba4ff036f4ac50ebd3951/pkgs/top-level/haskell-packages.nix#L222-L226

You can see that this is defined with `callPackage`, which is defined in that same file:

https://github.com/NixOS/nixpkgs/blob/af5b994d79e53709463ba4ff036f4ac50ebd3951/pkgs/top-level/haskell-packages.nix#L31-L34

`callPackage` specifically defines `overrides` as `packageOverrides`.  The change in this PR makes sure not to lose this.
