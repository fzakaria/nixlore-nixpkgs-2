From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: mark linux-only packages
Date: Thu, 13 May 2021 12:02:10 +0000
Message-ID: <122806.rc631759927@nixpkgs.nixlore.dev>
In-Reply-To: <122806.rc631692098@nixpkgs.nixlore.dev>
References: <122806@nixpkgs.nixlore.dev> <122806.rc631692098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122806#discussion_r631759927
X-GitHub-Login: maralorn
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

No, the next merge is not supposed to be happening past branch-off. The date given there is the usual time window of two weeks.
