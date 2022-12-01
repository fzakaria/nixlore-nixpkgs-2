From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.callCabal2nix: allow setting source filter
Date: Thu, 01 Dec 2022 22:37:54 +0000
Message-ID: <195285.rc1037624202@nixpkgs.nixlore.dev>
In-Reply-To: <195285.patch.74e2574979c5@nixpkgs.nixlore.dev>
References: <195285@nixpkgs.nixlore.dev> <195285.patch.74e2574979c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195285#discussion_r1037624202
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -181,9 +181,37 @@ let
>        };
>      }) (self.callPackage src args);
>  
> +    # Creates a Haskell package from a source package by calling cabal2nix on the source.
> +    callCabal2nixWithOptions' =

I agree that it is nice to have this function.  I've wanted this functionality myself.

But would you be able to come up with a better name for `callCabal2nixWithOptions'`?  Maybe, `callCabal2nixConfigurable` (not that that is much better...)?
