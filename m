From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Imlib2: Add JPEGXL and Postscript support, make webp support optional
Date: Sat, 20 Aug 2022 00:17:48 +0000
Message-ID: <186492.rc950619420@nixpkgs.nixlore.dev>
In-Reply-To: <186492.rc950566813@nixpkgs.nixlore.dev>
References: <186492@nixpkgs.nixlore.dev> <186492.rc950566813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186492#discussion_r950619420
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

To be honest, I would rather just make the full variant the default. As mentioned above, all those libraries will already be part of the system closure of any desktop system. And at that point the minimal variant does not make much sense.

It is hard to tell whether the apps were subtly broken – e.g. if some album art in a music player does not show, the user might just assume it is not available, rather than that it is in webp format and there is a missing dependency.

The point of an image library should be that it can open images and as such, I would say that mere 200 MB increase (most likely amortized) is worth it.

But I am not familiar with imlib2 specifically – maybe each app needs to explicitly declare which formats it wants to use, in which case adding more dependencies would not really do anything.
