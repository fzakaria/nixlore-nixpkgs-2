From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glfw: hardwire path to libGL.so.1 the intended way
Date: Wed, 03 Feb 2021 11:32:04 +0000
Message-ID: <111689.rc569340287@nixpkgs.nixlore.dev>
In-Reply-To: <111689.rc569269081@nixpkgs.nixlore.dev>
References: <111689@nixpkgs.nixlore.dev> <111689.rc569269081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111689#discussion_r569340287
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glfw/3.x.nix b/pkgs/development/libraries/glfw/3.x.nix
> @@ -24,9 +24,9 @@ stdenv.mkDerivation rec {
> [...]
>    cmakeFlags = [ "-DBUILD_SHARED_LIBS=ON" ];
>  
> -  preConfigure  = lib.optional (!stdenv.isDarwin) ''
> -    substituteInPlace src/glx_context.c --replace "libGL.so.1" "${lib.getLib libGL}/lib/libGL.so.1"
> -  '';
> +  CXXFLAGS = lib.optional (!stdenv.isDarwin) [
> +    "-D_GLFW_GLX_LIBRARY=${lib.getLib libGL}/lib/libGL.so.1"
> +  ];

I took your suggestion and added the conditional for macOS. Thank you.
