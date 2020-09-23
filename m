From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-loader: fix pkgconfig libdir path
Date: Wed, 23 Sep 2020 21:40:04 +0000
Message-ID: <97679.rc493910985@nixpkgs.nixlore.dev>
In-Reply-To: <97679.rc491704028@nixpkgs.nixlore.dev>
References: <97679@nixpkgs.nixlore.dev> <97679.rc491704028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97679#discussion_r493910985
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vulkan-loader/default.nix b/pkgs/development/libraries/vulkan-loader/default.nix
> @@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
>    enableParallelBuilding = true;
>  
>    preConfigure = ''
> -    substituteInPlace loader/vulkan.pc.in --replace 'includedir=''${prefix}/include' 'includedir=${vulkan-headers}/include'
> +    substituteInPlace loader/vulkan.pc.in --replace 'includedir=''${prefix}/include' 'includedir=${vulkan-headers}/include' --replace 'libdir=''${exec_prefix}/@CMAKE_INSTALL_LIBDIR@' 'libdir=@CMAKE_INSTALL_LIBDIR@'

Done
