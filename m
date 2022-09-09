From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL_compat: Fix on Darwin
Date: Fri, 09 Sep 2022 01:25:45 +0000
Message-ID: <190390.rc966544130@nixpkgs.nixlore.dev>
In-Reply-To: <190390.rc966541268@nixpkgs.nixlore.dev>
References: <190390@nixpkgs.nixlore.dev> <190390.rc966541268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190390#discussion_r966544130
X-GitHub-Login: OPNA2608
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

I haven't specifically tested cross-compiling, where the nuances of `*Platform` would become relevant, but `targetPlatform` should only be needed when compiling something that produces something for another platform (like a compiler).

https://nixos.org/manual/nixpkgs/stable/#ssec-cross-platform-parameters

`buildPlatform` is the platform we're building X on, `hostPlatform` the platform we're building X for and `targetPlatform` the platform X itself builds for. To my understanding, `host` should be the correct one here.
