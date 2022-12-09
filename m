From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib2geom: fix tests on i686
Date: Fri, 09 Dec 2022 22:00:43 +0000
Message-ID: <204868.rc1044871388@nixpkgs.nixlore.dev>
In-Reply-To: <204868.rc1043924633@nixpkgs.nixlore.dev>
References: <204868@nixpkgs.nixlore.dev> <204868.rc1043924633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204868#discussion_r1044871388
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lib2geom/default.nix b/pkgs/development/libraries/lib2geom/default.nix
> @@ -37,17 +37,17 @@ stdenv.mkDerivation rec {
> [...]
>    cmakeFlags = [
>      "-D2GEOM_BUILD_SHARED=ON"
>    ];
>  
> -  doCheck = true;
> +  # Enable when this is fixed:
> +  # https://gitlab.com/inkscape/lib2geom/-/issues/49
> +  doCheck = !stdenv.hostPlatform.isi686;

> It's just that I don't think we should touch any other platforms in any way for the sake of i686

It is totally fine to apply a patch for all platforms if it is only required for once.
