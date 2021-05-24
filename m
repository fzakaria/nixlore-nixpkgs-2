From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] GIS: random bumps
Date: Mon, 24 May 2021 22:44:48 +0000
Message-ID: <124299.rc638336810@nixpkgs.nixlore.dev>
In-Reply-To: <124299@nixpkgs.nixlore.dev>
References: <124299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124299#discussion_r638336810
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/gplates/default.nix b/pkgs/applications/science/misc/gplates/default.nix
> @@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ cmake ];
>    buildInputs = [
> -    qt4 qwt6_qt4 libGLU libGL glew gdal cgal proj python2
> +    qt4 qwt6_qt4 libGLU libGL glew gdal cgal proj7 python2

This means GPlates is using PROJ 7, but also using GDAL which in turn uses PROJ 8. Should we use `gdal.override { proj = proj7 }` instead?
