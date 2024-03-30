From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow callCabal2nix callers to tweak its source filtering
Date: Sat, 30 Mar 2024 20:20:19 +0000
Message-ID: <257730.rc1545491589@nixpkgs.nixlore.dev>
In-Reply-To: <257730.patch.99a617bfe13e@nixpkgs.nixlore.dev>
References: <257730@nixpkgs.nixlore.dev> <257730.patch.99a617bfe13e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257730#discussion_r1545491589
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -207,16 +207,21 @@ in package-set { inherit pkgs lib callPackage; } self // {
>           });
>  
>      # Creates a Haskell package from a source package by calling cabal2nix on the source.
> -    callCabal2nixWithOptions = name: src: extraCabal2nixOptions: args:
> +    callCabal2nixWithOptions = name: src: opts: args:
>        let
> -        filter = path: type:
> +        checkOpts = x@{extraCabal2nixOptions ? "", srcModifier ? null}: { inherit extraCabal2nixOptions srcModifier; };

Unused `x@`.
