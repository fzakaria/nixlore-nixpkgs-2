From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: 2020.2.254 -> 2020.3.279
Date: Mon, 07 Sep 2020 17:13:53 +0000
Message-ID: <97019.rc484526707@nixpkgs.nixlore.dev>
In-Reply-To: <97019.patch.405f49dc4aa4@nixpkgs.nixlore.dev>
References: <97019@nixpkgs.nixlore.dev> <97019.patch.405f49dc4aa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97019#discussion_r484526707
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/mkl/default.nix b/pkgs/development/libraries/science/math/mkl/default.nix
> @@ -19,14 +19,18 @@ let
> [...]
> -  spot = if stdenvNoCC.isDarwin then "3" else "2";
> -  rel = if stdenvNoCC.isDarwin then "199" else "254";
> +  spot = if stdenvNoCC.isDarwin then "3" else "3";
> +  rel = if stdenvNoCC.isDarwin then "199" else "279";
> +
> +  # Replace `openmpSpot` by `spot` after 2020.3. Release 2020.03
> +  # adresses performance regressions and does not update OpenMP.
> +  openmpSpot = if stdenvNoCC.isDarwin then spot else "2";

Thanks for the nice comment explaining what's going on here!  :+1:
