From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libavif: build gdk-pixbuf loader and thumbnailer
Date: Sat, 22 Jul 2023 10:38:44 +0000
Message-ID: <244723.rc1271280128@nixpkgs.nixlore.dev>
In-Reply-To: <244723.patch.a38770bd6911@nixpkgs.nixlore.dev>
References: <244723@nixpkgs.nixlore.dev> <244723.patch.a38770bd6911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244723#discussion_r1271280128
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libavif/default.nix b/pkgs/development/libraries/libavif/default.nix
> @@ -45,6 +55,23 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace contrib/gdk-pixbuf/avif.thumbnailer.in \
> +      --replace '@CMAKE_INSTALL_FULL_BINDIR@/gdk-pixbuf-thumbnailer' "$out/bin/avif-thumbnailer"
> +  '';
> +
> +  PKG_CONFIG_GDK_PIXBUF_2_0_GDK_PIXBUF_MODULEDIR = gdkPixbufModuleDir;

Move this under `env` attribute for eventual structuredAttrs support.
