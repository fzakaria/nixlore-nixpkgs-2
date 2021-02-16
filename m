From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glfw: hardwire path to libGL.so.1 the intended way
Date: Tue, 16 Feb 2021 22:13:38 +0000
Message-ID: <111689.rc577175788@nixpkgs.nixlore.dev>
In-Reply-To: <111689.patch.682da86024e6@nixpkgs.nixlore.dev>
References: <111689@nixpkgs.nixlore.dev> <111689.patch.682da86024e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111689#discussion_r577175788
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glfw/3.x.nix b/pkgs/development/libraries/glfw/3.x.nix
> @@ -22,11 +22,11 @@ stdenv.mkDerivation rec {
> [...]
> -  cmakeFlags = [ "-DBUILD_SHARED_LIBS=ON" ];
> -
> -  preConfigure  = lib.optional (!stdenv.isDarwin) ''
> -    substituteInPlace src/glx_context.c --replace "libGL.so.1" "${lib.getLib libGL}/lib/libGL.so.1"
> -  '';
> +  cmakeFlags = [
> +    "-DBUILD_SHARED_LIBS=ON"
> +  ] ++ lib.optional (!stdenv.isDarwin) [

This should be `lib.optionals` since it's a list.
