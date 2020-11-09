From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freeimage: Unbundle dependencies, fix aarch64 support, and other fixes
Date: Mon, 09 Nov 2020 13:40:21 +0000
Message-ID: <92708.rc519821226@nixpkgs.nixlore.dev>
In-Reply-To: <92708.patch.2cc1925c040c@nixpkgs.nixlore.dev>
References: <92708@nixpkgs.nixlore.dev> <92708.patch.2cc1925c040c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92708#discussion_r519821226
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libjpeg-turbo/default.nix b/pkgs/development/libraries/libjpeg-turbo/default.nix
> @@ -20,6 +20,11 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ cmake nasm ];
>  
> +  prePatch = ''
> +    sed $'/^set(JPEG_SOURCES/ a\\transupp.c' -i CMakeLists.txt
> +    echo 'install(FILES ''${CMAKE_CURRENT_SOURCE_DIR}/transupp.h DESTINATION ''${CMAKE_INSTALL_INCLUDEDIR})' >> CMakeLists.txt

Can you make this a patch file? Otherwise it might break silently on upgrade.
