From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: mark linux-only packages
Date: Thu, 13 May 2021 11:51:52 +0000
Message-ID: <122806.rc631754816@nixpkgs.nixlore.dev>
In-Reply-To: <122806.rc631692098@nixpkgs.nixlore.dev>
References: <122806@nixpkgs.nixlore.dev> <122806.rc631692098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122806#discussion_r631754816
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/lib.nix b/pkgs/development/haskell-modules/lib.nix
> @@ -126,6 +126,10 @@ rec {
>     */
>    dontDistribute = drv: overrideCabal drv (drv: { hydraPlatforms = []; });
>  
> +  /* overridePlatforms changes the supported platforms for a package.
> +   */
> +  overridePlatforms = drv: fn: overrideCabal drv (drv: { platforms = fn pkgs.lib.platforms; });

I pushed a version that inlines everything.

I also rebased on the merge-base of `haskell-updates` and `master`. Is that sufficient for testing, or do we need to be on the latest `haskell-updates`?

The reason I'm targeting `master` is because of ZHF, and the next `haskell-updates` merge is scheduled post-branchoff: https://github.com/NixOS/nixpkgs/pull/122719
