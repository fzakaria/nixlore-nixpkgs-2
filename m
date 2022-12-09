From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib2geom: fix tests on i686
Date: Fri, 09 Dec 2022 19:14:45 +0000
Message-ID: <204868.rc1044759381@nixpkgs.nixlore.dev>
In-Reply-To: <204868.rc1043924633@nixpkgs.nixlore.dev>
References: <204868@nixpkgs.nixlore.dev> <204868.rc1043924633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204868#discussion_r1044759381
X-GitHub-Login: jtojnar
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

Right. But if we apply `https://gitlab.com/inkscape/lib2geom/-/commit/5b7c75dd3841cb415f163f0a81f556c57d3e0a83.patch` unconditionally, that should be fine.
