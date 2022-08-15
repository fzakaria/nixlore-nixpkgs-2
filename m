From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raylib: Add `waylandSupport` option
Date: Mon, 15 Aug 2022 10:07:36 +0000
Message-ID: <180287.rc945587996@nixpkgs.nixlore.dev>
In-Reply-To: <180287.rc945583866@nixpkgs.nixlore.dev>
References: <180287@nixpkgs.nixlore.dev> <180287.rc945583866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180287#discussion_r945587996
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/raylib/default.nix b/pkgs/development/libraries/raylib/default.nix
> @@ -19,17 +20,24 @@ stdenv.mkDerivation rec {
> [...]
>    nativeBuildInputs = [ cmake ];
> -  buildInputs = [
> -    mesa libGLU glfw libX11 libXi libXcursor libXrandr libXinerama
> -  ] ++ lib.optional alsaSupport alsa-lib
> -    ++ lib.optional pulseSupport libpulseaudio;
> +  buildInputs =
> +    if waylandSupport
> +    then [ ]

Also, if this means that I can build raylib without X11 support, then it would be great if we eventually make the X11 support optional too. But this can also be done in another PR.
