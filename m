From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.streamly: fix darwin override
Date: Tue, 03 May 2022 22:09:04 +0000
Message-ID: <171438.rc864297270@nixpkgs.nixlore.dev>
In-Reply-To: <171438.patch.c52b904e6664@nixpkgs.nixlore.dev>
References: <171438@nixpkgs.nixlore.dev> <171438.patch.c52b904e6664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171438#discussion_r864297270
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
> @@ -251,12 +251,17 @@ self: super: ({
> [...]
> +  streamly = overrideCabal (drv: {
>      libraryFrameworkDepends = [
>        darwin.apple_sdk.frameworks.Cocoa
>      ] ++ (drv.libraryFrameworkDepends or []);
> -  }) super.streamly_0_8_1_1;
> +  }) super.streamly;
> +
> +  streamly_0_8_2 = overrideCabal (drv: {

I think you can just drop this, since it is unused and just bound to cause the same kind of regression.

Unfortunately, with the way `haskellPackages` is organized (versioned packages having `hydraPlatforms = [ ];`) and the jobset implemented (evaluating the package list (not the derivation) for all platforms on a single one), Hydra won't pick the removal of the attribute up for us.

Possibly this override should become a cabal2nix PostProcess rule.
