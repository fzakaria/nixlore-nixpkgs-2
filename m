From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Hydra updates
Date: Tue, 29 Mar 2022 16:52:25 +0000
Message-ID: <160202.rc837699250@nixpkgs.nixlore.dev>
In-Reply-To: <160202.rc817076899@nixpkgs.nixlore.dev>
References: <160202@nixpkgs.nixlore.dev> <160202.rc817076899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160202#discussion_r837699250
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17241,8 +17241,7 @@ with pkgs;
>  
>    hwloc = callPackage ../development/libraries/hwloc {};
>  
> -  inherit (callPackage ../development/tools/misc/hydra { })
> -    hydra-unstable;
> +  hydra_unstable = callPackage ../development/tools/misc/hydra/unstable.nix { nix = nix_2_4; };

hydra.nixos.org shows garbage collection problems with 2.5 and 2.6, so staying on 2.4 might be the better choice.

https://github.com/NixOS/hydra/commit/78ef4ae9a56f3eab03a2482773818f210543837e
