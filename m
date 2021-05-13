From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: mark linux-only packages
Date: Thu, 13 May 2021 09:43:17 +0000
Message-ID: <122806.rc631692098@nixpkgs.nixlore.dev>
In-Reply-To: <122806.r658745098@nixpkgs.nixlore.dev>
References: <122806@nixpkgs.nixlore.dev> <122806.r658745098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122806#discussion_r631692098
X-GitHub-Login: sternenseemann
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

Not sure if I'm too happy with using a function here — there is really no need to as there is only one `platforms` set (as opposed to other cases where we use this type of API like `ghcWithPackages` where there are different sets the function could take packages from).

I guess the shortcut is nice, but I fear we introduce a unnecessary and potentially unintuitive API here. Interested to hear other opinions.
