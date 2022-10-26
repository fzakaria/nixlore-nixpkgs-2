From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencpn: add darwin support
Date: Wed, 26 Oct 2022 10:44:01 +0000
Message-ID: <197759.rc1005519779@nixpkgs.nixlore.dev>
In-Reply-To: <197759.patch.26962c878782@nixpkgs.nixlore.dev>
References: <197759@nixpkgs.nixlore.dev> <197759.patch.26962c878782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197759#discussion_r1005519779
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libunarr/default.nix b/pkgs/development/libraries/libunarr/default.nix
> @@ -16,11 +16,14 @@ stdenv.mkDerivation rec {
>      substituteInPlace pkg-config.pc.cmake \
>        --replace '$'{prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@ \
>        --replace '$'{prefix}/@CMAKE_INSTALL_INCLUDEDIR@ @CMAKE_INSTALL_FULL_INCLUDEDIR@
> +  '' + lib.optionalString stdenv.isDarwin ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace '-Wl,--no-undefined -Wl,--as-needed' '-Wl,-undefined,error'

Add a comment justifying why this is needed.
