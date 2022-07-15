From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mapnik: 3.1.0 -> unstable-2022-04-14
Date: Fri, 15 Jul 2022 23:02:48 +0000
Message-ID: <146039.rc922568158@nixpkgs.nixlore.dev>
In-Reply-To: <146039.patch.87c97a08e496@nixpkgs.nixlore.dev>
References: <146039@nixpkgs.nixlore.dev> <146039.patch.87c97a08e496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146039#discussion_r922568158
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mapnik/default.nix b/pkgs/development/libraries/mapnik/default.nix
> @@ -28,84 +47,67 @@ in stdenv.mkDerivation rec {
> [...]
> +  ];
>  
> -  preConfigure = ''
> -    patchShebangs ./configure
> +  # mapnik-config is currently not build with CMake. So we use the SCons for this one.
> +  preBuild = ''
> +    cd ..
> +    # We don't put scons into nativeBuildInputs, as we build the remainder of the project with cmake.

This breaks splicing and tho cross compile. Does scon not have a flag to disable it hooks?
