From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Imagemagick: modernize package options
Date: Fri, 15 Jul 2022 09:47:09 +0000
Message-ID: <181459.rc922003373@nixpkgs.nixlore.dev>
In-Reply-To: <181459.rc921446124@nixpkgs.nixlore.dev>
References: <181459@nixpkgs.nixlore.dev> <181459.rc921446124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181459#discussion_r922003373
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/ImageMagick/6.x.nix b/pkgs/applications/graphics/ImageMagick/6.x.nix
> @@ -30,35 +49,47 @@ stdenv.mkDerivation rec {
> [...]
> -      liblqr1 libpng libtiff libxml2 libheif libde265 djvulibre
> -    ]
> -    ++ lib.optionals (!stdenv.hostPlatform.isMinGW)
> -      [ openexr librsvg openjpeg ]
> -    ++ lib.optionals stdenv.isDarwin
> -      [ ApplicationServices Foundation ];
> +  buildInputs = [ ]
> +    ++ lib.optional zlibSupport zlib

Whenever I change a line next to such a line I simplify it but whatever you prefer.
