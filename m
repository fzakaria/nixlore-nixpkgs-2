From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.{ghcWithPackages, ghcWithHoogle}: make overrideable
Date: Wed, 22 Dec 2021 05:00:18 +0000
Message-ID: <146770.rc773600066@nixpkgs.nixlore.dev>
In-Reply-To: <146770.patch.ac72c1a61d51@nixpkgs.nixlore.dev>
References: <146770@nixpkgs.nixlore.dev> <146770.patch.ac72c1a61d51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146770#discussion_r773600066
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/with-packages-wrapper.nix b/pkgs/development/haskell-modules/with-packages-wrapper.nix
> @@ -1,16 +1,15 @@
> [...]
>  , ghcLibdir ? null # only used by ghcjs, when resolving plugins
>  }:
>  
> -assert ghcLibdir != null -> (ghc.isGhcjs or false);
> -
> -# This wrapper works only with GHC 6.12 or later.
> -assert lib.versionOlder "6.12" ghc.version || ghc.isGhcjs || ghc.isHaLVM;
> +selectPackages:

```suggestion
# This argument is a package selector for Haskell packages.
# Example:
#   (hpkgs: [ hpkgs.mtl hpkgs.lens ])
selectPackages:
```

Same change as above.
