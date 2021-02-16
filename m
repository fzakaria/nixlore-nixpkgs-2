From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glfw: hardwire path to libGL.so.1 the intended way
Date: Tue, 16 Feb 2021 23:44:56 +0000
Message-ID: <111689.rc577217694@nixpkgs.nixlore.dev>
In-Reply-To: <111689.rc577175788@nixpkgs.nixlore.dev>
References: <111689@nixpkgs.nixlore.dev> <111689.rc577175788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111689#discussion_r577217694
X-GitHub-Login: Luflosi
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

Good find. Should I make a PR to fix this or would you like to push a fix?
What does this mean in practice? What's broken if it's like this?
