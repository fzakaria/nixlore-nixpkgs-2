From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: mark linux-only packages
Date: Thu, 13 May 2021 12:22:54 +0000
Message-ID: <122806.rc631770071@nixpkgs.nixlore.dev>
In-Reply-To: <122806.rc631692098@nixpkgs.nixlore.dev>
References: <122806@nixpkgs.nixlore.dev> <122806.rc631692098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122806#discussion_r631770071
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

Alright, in that case, I switched target branch and rebased on current `haskell-updates`. 👍
