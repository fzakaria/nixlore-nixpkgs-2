From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] pythonPackages: removes Python2 broken packages
Date: Thu, 21 Oct 2021 21:38:11 +0000
Message-ID: <141794.rc734064195@nixpkgs.nixlore.dev>
In-Reply-To: <141794.rc734014967@nixpkgs.nixlore.dev>
References: <141794@nixpkgs.nixlore.dev> <141794.rc734014967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141794#discussion_r734064195
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/grass/default.nix b/pkgs/applications/gis/grass/default.nix
> @@ -17,8 +17,9 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ pkg-config ];
>    buildInputs = [ flex bison zlib proj gdal libtiff libpng fftw sqlite cairo proj
>    readline ffmpeg_3 makeWrapper wxGTK30 netcdf geos postgresql libmysqlclient blas
> -  libLAS proj-datumgrid ]
> -    ++ (with python2Packages; [ python python-dateutil wxPython30 numpy ]);
> +  libLAS proj-datumgrid ];
> +    # FIXME: Needs to be migrated to Python 3:

I have e-mailed maintainer `matthewtpickering` asking to upgrade the package to Python 3.
I also had a second look into `grass`. Upgraded it. Solved several issues and refactored it as best as I could. But it is still broken.
