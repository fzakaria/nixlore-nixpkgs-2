From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.xtensor-python: 0.25.1 -> 0.26.1
Date: Fri, 25 Aug 2023 08:29:48 +0000
Message-ID: <225904.rc1305360320@nixpkgs.nixlore.dev>
In-Reply-To: <225904.patch.27a935d0710a@nixpkgs.nixlore.dev>
References: <225904@nixpkgs.nixlore.dev> <225904.patch.27a935d0710a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225904#discussion_r1305360320
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xtensor/default.nix b/pkgs/development/libraries/xtensor/default.nix
> @@ -2,36 +2,38 @@
> [...]
> -    sha256 = "1ayrhyh9x33b87ic01b4jzxc8x27yxpxzya5x54ikazvz8p71n14";
> +    sha256 = "sha256-cTzQSXn9REp/sPCMmBFJkTW0GS2CFOjPvgGlYG6pxT0=";
>    };
>  
> +  # https://github.com/xtensor-stack/xtensor/issues/2542
> +  postPatch = ''
> +    substituteInPlace xtensor.pc.in \
> +      --replace '$'{prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@

I'd upstream a patch for this change.
