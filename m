From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.{ghcWithPackages, ghcWithHoogle}: make overrideable
Date: Wed, 22 Dec 2021 04:59:48 +0000
Message-ID: <146770.rc773599943@nixpkgs.nixlore.dev>
In-Reply-To: <146770.patch.ac72c1a61d51@nixpkgs.nixlore.dev>
References: <146770@nixpkgs.nixlore.dev> <146770.patch.ac72c1a61d51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146770#discussion_r773599943
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hoogle.nix b/pkgs/development/haskell-modules/hoogle.nix
> @@ -23,12 +23,16 @@
> [...]
> -{ lib, stdenv, buildPackages
> -, hoogle, writeText, ghc
> -, packages
> +{ lib, stdenv, buildPackages, haskellPackages
> +, writeText
>  }:
>  
> +selectPackages:

```suggestion
# This argument is a package selector for Haskell packages.
# Example:
#   (hpkgs: [ hpkgs.mtl hpkgs.lens ])
selectPackages:
```

I think it is obvious to us what this `selectPackages` argument is, but I imagine it might not be as obvious to a new user.
