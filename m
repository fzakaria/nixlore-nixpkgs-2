From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Imlib2: Add JPEGXL and Postscript support, make webp support optional
Date: Fri, 19 Aug 2022 21:26:56 +0000
Message-ID: <186492.rc950566813@nixpkgs.nixlore.dev>
In-Reply-To: <186492.patch.ea2c8499e1e8@nixpkgs.nixlore.dev>
References: <186492@nixpkgs.nixlore.dev> <186492.patch.ea2c8499e1e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186492#discussion_r950566813
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/imlib2/default.nix b/pkgs/development/libraries/imlib2/default.nix
> @@ -1,14 +1,16 @@
> [...]
>  , x11Support ? true, xlibsWrapper ? null
> -# Compilation error on Darwin with librsvg. For more information see:
> -# https://github.com/NixOS/nixpkgs/pull/166452#issuecomment-1090725613
> -, svgSupport ? !stdenv.isDarwin
> -, heifSupport ? !stdenv.isDarwin
> +, svgSupport ? false
> +, heifSupport ? false
> +, webpSupport ? false

Set of default flags should not be minimal but rather what is useful to majority of reverse dependencies. E.g. if a music player uses imlib2 to render album art obtained from web, I would expect it to require imlib2 compiled with webp support. Or application launcher will need SVG support to render app icons.
