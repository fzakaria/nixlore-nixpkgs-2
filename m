From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: adding ability to disable X11 support
Date: Sun, 14 Mar 2021 22:41:09 +0000
Message-ID: <116301.rc593973191@nixpkgs.nixlore.dev>
In-Reply-To: <116301.rc593969038@nixpkgs.nixlore.dev>
References: <116301@nixpkgs.nixlore.dev> <116301.rc593969038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116301#discussion_r593973191
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/ImageMagick/7.0.nix b/pkgs/applications/graphics/ImageMagick/7.0.nix
> @@ -62,7 +63,7 @@ stdenv.mkDerivation {
>  
>    propagatedBuildInputs =
>      [ bzip2 freetype libjpeg lcms2 ]
> -    ++ lib.optionals (!stdenv.hostPlatform.isMinGW)
> +    ++ lib.optionals (x11Support && !stdenv.hostPlatform.isMinGW)
>        [ libX11 libXext libXt libwebp ]

It's definitely used: https://github.com/ImageMagick/ImageMagick/blob/7.0.11-3/configure.ac#L2851
