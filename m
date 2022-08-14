From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tesseract5: fix darwin compilation
Date: Sun, 14 Aug 2022 10:10:59 +0000
Message-ID: <186611.rc945263473@nixpkgs.nixlore.dev>
In-Reply-To: <186611.patch.195833f20c85@nixpkgs.nixlore.dev>
References: <186611@nixpkgs.nixlore.dev> <186611.patch.195833f20c85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186611#discussion_r945263473
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/tesseract/tesseract5.nix b/pkgs/applications/graphics/tesseract/tesseract5.nix
> @@ -1,5 +1,7 @@
>  { lib, stdenv, fetchFromGitHub, autoreconfHook, autoconf-archive, pkg-config
> -, leptonica, libpng, libtiff, icu, pango, opencl-headers, fetchpatch }:
> +, leptonica, libpng, libtiff, icu, pango, opencl-headers, fetchpatch
> +, darwin

This is not how we normally do things, however in this case it's a solution that doesn't require complicated rewrite of https://github.com/NixOS/nixpkgs/blob/07d567ed0ae7981fab5b0dae27da9ebca9fd7ed5/pkgs/applications/graphics/tesseract/wrapper.nix

Passing the frameworks separately the way we do it in all-packages requires either:
- the wrapper to ignore them for tesseract3/4,
- tesseract3/4 to accept them and leave unused, or
- using `...` to ignore them

Neither of those seem better than making an exception for accepting darwin here.

Feel free to suggest other solutions though.
