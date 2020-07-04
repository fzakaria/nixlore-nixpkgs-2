From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hepmc3: 3.2.0 -> 3.2.2
Date: Sat, 04 Jul 2020 00:04:49 +0000
Message-ID: <92078.rc449721799@nixpkgs.nixlore.dev>
In-Reply-To: <92078.patch.982878fb0891@nixpkgs.nixlore.dev>
References: <92078@nixpkgs.nixlore.dev> <92078.patch.982878fb0891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92078#discussion_r449721799
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
> @@ -13,11 +13,10 @@ stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [ makeWrapper cmake pkgconfig ];
> -  buildInputs = [ gl2ps pcre python zlib libxml2 lz4 lzma gsl xxHash ]
> -    ++ stdenv.lib.optionals (!stdenv.isDarwin) [ libX11 libXpm libXft libXext libGLU libGL ]
> -    ++ stdenv.lib.optionals (stdenv.isDarwin) [ Cocoa OpenGL ]
> +  buildInputs = [ gl2ps pcre zlib libxml2 lz4 lzma gsl xxHash python.pkgs.numpy ]

I would prefer to keep python dependency explicitly. One of the reasons being that ROOT can be built without numpy but with python.
