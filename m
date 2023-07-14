From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdal: 3.7.0 -> 3.7.1 and add package tests
Date: Fri, 14 Jul 2023 10:18:48 +0000
Message-ID: <243422.rc1263565637@nixpkgs.nixlore.dev>
In-Reply-To: <243422.patch.bfe4db82ae0c@nixpkgs.nixlore.dev>
References: <243422@nixpkgs.nixlore.dev> <243422.patch.bfe4db82ae0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243422#discussion_r1263565637
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/tests.nix b/pkgs/development/libraries/gdal/tests.nix
> @@ -0,0 +1,45 @@
> [...]
> +      -ot UInt16 \
> +      -a_nodata 255 \
> +      -burn 0 \
> +      -outsize 800 600 \
> +      -co COMPRESS=LZW \
> +      test.tif
> +
> +    ${gdal}/bin/gdalinfo ./test.tif

```suggestion
runCommand "${pname}-tests" {
  nativeBuildInputs = [ gdal ];
  meta.timeout = 60;
} ''
    # test version
    ogrinfo --version \
      | grep 'GDAL ${version}'

    gdalinfo --version \
      | grep 'GDAL ${version}'


    # test formats
    ogrinfo --formats \
      | grep 'GPKG.*GeoPackage'

    gdalinfo --formats \
      | grep 'GTiff.*GeoTIFF'


    # test vector file
    echo -e "Latitude,Longitude,Name\n48.1,0.25,'Test point'" > test.csv
    ogrinfo ./test.csv


    # test raster file
    gdal_create \
      -a_srs "EPSG:4326" \
      -of GTiff \
      -ot UInt16 \
      -a_nodata 255 \
      -burn 0 \
      -outsize 800 600 \
      -co COMPRESS=LZW \
      test.tif

    gdalinfo ./test.tif
```
