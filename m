From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: adding ability to disable X11 support
Date: Sun, 14 Mar 2021 14:50:48 +0000
Message-ID: <116301.rc593912354@nixpkgs.nixlore.dev>
In-Reply-To: <116301.patch.326a589064be@nixpkgs.nixlore.dev>
References: <116301@nixpkgs.nixlore.dev> <116301.patch.326a589064be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116301#discussion_r593912354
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

I'm wondering whether imagemagick7 even works on MinGW. Maybe @ajs124 knows? See https://github.com/NixOS/nixpkgs/commit/da0d4925f59f87fdec61237cbf910ea99ee04ae2.
