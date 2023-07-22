From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libavif: build gdk-pixbuf loader and thumbnailer
Date: Sat, 22 Jul 2023 10:41:17 +0000
Message-ID: <244723.rc1271280415@nixpkgs.nixlore.dev>
In-Reply-To: <244723.patch.a38770bd6911@nixpkgs.nixlore.dev>
References: <244723@nixpkgs.nixlore.dev> <244723.patch.a38770bd6911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244723#discussion_r1271280415
X-GitHub-Login: jtojnar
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

Maybe something like `$out/libexec/gdk-pixbuf-thumbnailer-with-avif` so it does not pollute `PATH` when accidentally installed. And so that the relationship to `gdk-pixbuf-thumbnailer` is cleaner.
