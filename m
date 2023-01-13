From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis, qgis-ltr: fix dependencies on darwin
Date: Fri, 13 Jan 2023 02:05:25 +0000
Message-ID: <157862.rc1068846241@nixpkgs.nixlore.dev>
In-Reply-To: <157862.rc1068832545@nixpkgs.nixlore.dev>
References: <157862@nixpkgs.nixlore.dev> <157862.rc1068832545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157862#discussion_r1068846241
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/unwrapped.nix b/pkgs/applications/gis/qgis/unwrapped.nix
> @@ -132,31 +138,76 @@ in mkDerivation rec {
>  
>    cmakeFlags = [
>      "-DWITH_3D=True"
> -    "-DWITH_PDAL=TRUE"
>    ] ++ lib.optional (!withWebKit) "-DWITH_QTWEBKIT=OFF"
> +    ++ lib.optional stdenv.isLinux "-DWITH_PDAL=TRUE"

Good call -- it was broken a long time ago and I just assumed that was still true. Fixed since October with https://github.com/NixOS/nixpkgs/pull/195216. Will revise.
