From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] various cross and gobject-introspection fixes
Date: Thu, 07 Jul 2022 20:06:58 +0000
Message-ID: <177538.rc916241005@nixpkgs.nixlore.dev>
In-Reply-To: <177538.patch.1bd8727a4ca5@nixpkgs.nixlore.dev>
References: <177538@nixpkgs.nixlore.dev> <177538.patch.1bd8727a4ca5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177538#discussion_r916241005
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
> @@ -291,11 +292,15 @@ stdenv.mkDerivation {
> [...]
>      "-DOPENCV_ENABLE_NONFREE=${printEnabled enableUnfree}"
>      "-DBUILD_TESTS=OFF"
>      "-DBUILD_PERF_TESTS=OFF"
>      "-DBUILD_DOCS=${printEnabled enableDocs}"
> +    # "OpenCV disables pkg-config to avoid using of host libraries. Consider using PKG_CONFIG_LIBDIR to specify target SYSROOT"
> +    # but we have proper separation of build and host libs :), fixes cross
> +    "-DOPENCV_ENABLE_PKG_CONFIG=ON"
>      (opencvFlag "IPP" enableIpp)

Woo!
