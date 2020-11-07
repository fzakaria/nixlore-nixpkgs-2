From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskellPackages.update-nix-fetchgit fixes
Date: Sat, 07 Nov 2020 05:09:18 +0000
Message-ID: <102997.rc519101551@nixpkgs.nixlore.dev>
In-Reply-To: <102997.patch.cd8f0bd0ac06@nixpkgs.nixlore.dev>
References: <102997@nixpkgs.nixlore.dev> <102997.patch.cd8f0bd0ac06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102997#discussion_r519101551
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/lib.nix b/pkgs/development/haskell-modules/lib.nix
> @@ -156,6 +156,9 @@ rec {
>    addBuildDepend = drv: x: addBuildDepends drv [x];
>    addBuildDepends = drv: xs: overrideCabal drv (drv: { buildDepends = (drv.buildDepends or []) ++ xs; });
>  
> +  addTestToolDepend = drv: x: addTestToolDepends drv [x];
> +  addTestToolDepends = drv: xs: overrideCabal drv (drv: { testToolDepends = (drv.testToolDepends or []) ++ xs; });

Great, thanks for adding this :-)
