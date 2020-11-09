From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freeimage: Unbundle dependencies, fix aarch64 support, and other fixes
Date: Mon, 09 Nov 2020 13:41:00 +0000
Message-ID: <92708.rc519821598@nixpkgs.nixlore.dev>
In-Reply-To: <92708.patch.96d50327bc59@nixpkgs.nixlore.dev>
References: <92708@nixpkgs.nixlore.dev> <92708.patch.96d50327bc59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92708#discussion_r519821598
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtiff/default.nix b/pkgs/development/libraries/libtiff/default.nix
> @@ -17,15 +18,20 @@ stdenv.mkDerivation rec {
>      sha256 = "0d46bdvxdiv59lxnb0xz9ywm8arsr6xsapi5s6y6vnys2wjz6aax";
>    };
>  
> +  # This is for freeimage support: FreeImage depends on the private headers
> +  prePatch = ''
> +    sed $'/^set(tiff_HEADERS/ a\\  tiffiop.h\\n  ''${CMAKE_CURRENT_BINARY_DIR}/tif_config.h\\n  tif_dir.h' -i libtiff/CMakeLists.txt

Also here.
