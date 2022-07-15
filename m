From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix_2_10: enable LTO in GCC builds
Date: Fri, 15 Jul 2022 09:09:30 +0000
Message-ID: <181535.rc921973006@nixpkgs.nixlore.dev>
In-Reply-To: <181535.rc921724372@nixpkgs.nixlore.dev>
References: <181535@nixpkgs.nixlore.dev> <181535.rc921724372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181535#discussion_r921973006
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -943,10 +943,7 @@ mapAliases ({
>    nixFlakes = nixVersions.stable; # Added 2021-05-21
>    nixStable = nixVersions.stable; # Added 2022-01-24
>    nixUnstable = nixVersions.unstable; # Added 2022-01-26
> -  nix_2_3 = nixVersions.nix_2_3;
> -  nix_2_4 = nixVersions.nix_2_4;
> -  nix_2_5 = nixVersions.nix_2_5;
> -  nix_2_6 = nixVersions.nix_2_6;
> +  inherit (nixVersions) nix_2_3 nix_2_4 nix_2_5 nix_2_6 nix_2_7 nix_2_8 nix_2_9 nix_2_10;

@lovesegfault I pushed one more commit that throws with a better error message if you try to use the nix versioned top-level aliases, with the exception of `nix_2_3` (that may still being used around).

WDYT?
