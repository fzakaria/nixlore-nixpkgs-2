From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL_compat: Fix on Darwin
Date: Fri, 09 Sep 2022 03:59:20 +0000
Message-ID: <190390.rc966600735@nixpkgs.nixlore.dev>
In-Reply-To: <190390.rc966541268@nixpkgs.nixlore.dev>
References: <190390@nixpkgs.nixlore.dev> <190390.rc966541268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190390#discussion_r966600735
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/SDL_compat/default.nix b/pkgs/development/libraries/SDL_compat/default.nix
> @@ -25,25 +28,39 @@ stdenv.mkDerivation rec {
> [...]
>  
>    enableParallelBuilding = true;
>  
>    setupHook = ../SDL/setup-hook.sh;
>  
>    postFixup = ''
> -    for lib in $out/lib/*.so* ; do
> +    for lib in $out/lib/*${stdenv.hostPlatform.extensions.sharedLibrary}* ; do

I stand corrected!
