From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf4: enable fortran and netcdf support
Date: Tue, 09 May 2023 12:52:15 +0000
Message-ID: <230845.rc1188550604@nixpkgs.nixlore.dev>
In-Reply-To: <230845.patch.4a33d3980cb7@nixpkgs.nixlore.dev>
References: <230845@nixpkgs.nixlore.dev> <230845.patch.4a33d3980cb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230845#discussion_r1188550604
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hdf4/default.nix b/pkgs/tools/misc/hdf4/default.nix
> @@ -75,17 +78,22 @@ stdenv.mkDerivation rec {
>      "-DHDF4_BUILD_UTILS=ON"
>      "-DHDF4_BUILD_WITH_INSTALL_NAME=OFF"
>      "-DHDF4_ENABLE_JPEG_LIB_SUPPORT=ON"
> -    "-DHDF4_ENABLE_NETCDF=OFF"
> +    "-DHDF4_ENABLE_NETCDF=ON"

It seems that `gdal` and `gnudatalanguage` can not handle this setting. I would recommend to make it optional and set the default to false.
