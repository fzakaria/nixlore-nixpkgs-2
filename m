From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-generic-builder: allow passing flags to the test suite(s)
Date: Thu, 10 Jun 2021 08:23:25 +0000
Message-ID: <126364.rc648962251@nixpkgs.nixlore.dev>
In-Reply-To: <126364.rc648777048@nixpkgs.nixlore.dev>
References: <126364@nixpkgs.nixlore.dev> <126364.rc648777048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126364#discussion_r648962251
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -58,7 +58,7 @@ in
>  , pkg-configDepends ? [], libraryPkgconfigDepends ? [], executablePkgconfigDepends ? [], testPkgconfigDepends ? [], benchmarkPkgconfigDepends ? []
>  , testDepends ? [], testHaskellDepends ? [], testSystemDepends ? [], testFrameworkDepends ? []
>  , benchmarkDepends ? [], benchmarkHaskellDepends ? [], benchmarkSystemDepends ? [], benchmarkFrameworkDepends ? []
> -, testTarget ? ""
> +, testTarget ? "", testFlags ? []

I'm a bit sceptical that it is actually a good thing having all these functions for specific arguments. In some cases they are justified when there is an element of “doing the right thing” to it (like `appendConfigureFlags`, …) and when the overrides are more complicated yet reusable (`generateOptparseApplicativeCompion`, `justStaticExecutables`, ...).

In this case `overrideCabal` is perfectly fine for setting this and my intention is to document this in the manual, I have already documented all existing arguments to `haskellPackages.mkDerivation` (which was apparently needed as I had to check the `cabal2nix` source for some details…) and would add `testFlags` there as well when this is merged.
