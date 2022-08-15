From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raylib: Add `waylandSupport` option
Date: Mon, 15 Aug 2022 10:00:52 +0000
Message-ID: <180287.rc945583866@nixpkgs.nixlore.dev>
In-Reply-To: <180287.patch.e294c98f0f67@nixpkgs.nixlore.dev>
References: <180287@nixpkgs.nixlore.dev> <180287.patch.e294c98f0f67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180287#discussion_r945583866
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

I have a question about this one. This way it seems, that if I enable `waylandSupport`, that I loose X11 support. Is this really the case with raylib? Can't I not have a build that supports both? Because if yes, then the only thing that should change for the buildinputs would be glfw.
