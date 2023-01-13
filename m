From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis, qgis-ltr: fix dependencies on darwin
Date: Fri, 13 Jan 2023 01:36:08 +0000
Message-ID: <157862.rc1068832545@nixpkgs.nixlore.dev>
In-Reply-To: <157862.patch.d5a42c077096@nixpkgs.nixlore.dev>
References: <157862@nixpkgs.nixlore.dev> <157862.patch.d5a42c077096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157862#discussion_r1068832545
X-GitHub-Login: Et7f3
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

Why this change ? it seems to build fine on Mac with this.
