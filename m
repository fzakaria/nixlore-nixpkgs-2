From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Imlib2: Add JPEGXL and Postscript support, make webp support optional
Date: Fri, 19 Aug 2022 22:16:59 +0000
Message-ID: <186492.rc950586782@nixpkgs.nixlore.dev>
In-Reply-To: <186492.rc950566813@nixpkgs.nixlore.dev>
References: <186492@nixpkgs.nixlore.dev> <186492.rc950566813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186492#discussion_r950586782
X-GitHub-Login: risicle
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

Sure, I was just basing it on the fact that support for each of these formats was only added in the last few months (also by @nagy) so clearly everyone coped well enough without these for years before now :shrug: 

Do say if you specifically think one or more of these should be enabled by default.

Also, there's nothing stopping an **application** choosing to use `imlib2Full` if it has a specific need for one of these formats.
