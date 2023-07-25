From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libavif: build gdk-pixbuf loader and thumbnailer
Date: Tue, 25 Jul 2023 16:55:03 +0000
Message-ID: <244723.rc1273840156@nixpkgs.nixlore.dev>
In-Reply-To: <244723.rc1271280415@nixpkgs.nixlore.dev>
References: <244723@nixpkgs.nixlore.dev> <244723.rc1271280415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244723#discussion_r1273840156
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libavif/default.nix b/pkgs/development/libraries/libavif/default.nix
> @@ -45,6 +55,23 @@ stdenv.mkDerivation rec {
>      libyuv
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace contrib/gdk-pixbuf/avif.thumbnailer.in \
> +      --replace '@CMAKE_INSTALL_FULL_BINDIR@/gdk-pixbuf-thumbnailer' "$out/bin/avif-thumbnailer"

I guess that would be a breaking change
