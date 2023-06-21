From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libiconvReal: implement ABI compatibility on Darwin
Date: Wed, 21 Jun 2023 15:07:23 +0000
Message-ID: <238993.rc1237167052@nixpkgs.nixlore.dev>
In-Reply-To: <238993.rc1237108135@nixpkgs.nixlore.dev>
References: <238993@nixpkgs.nixlore.dev> <238993.rc1237108135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238993#discussion_r1237167052
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libiconv/default.nix b/pkgs/development/libraries/libiconv/default.nix
> @@ -28,8 +28,35 @@ stdenv.mkDerivation rec {
> [...]
> +  # This is hacky, but `libiconv.dylib` needs to reexport `libcharset.dylib` to match the behavior
> +  # of the system libiconv on Darwin. Trying to do this by modifying the `Makefile` results in an
> +  # error linking `iconv` because `libcharset.dylib` is not at its final path yet. Avoid the error
> +  # by building without the reexport then clean and rebuild `libiconv.dylib` with the reexport.
> +  #
> +  # For an explanation why `libcharset.dylib` is reexported, see:
> +  # https://github.com/apple-oss-distributions/libiconv/blob/a167071feb7a83a01b27ec8d238590c14eb6faff/xcodeconfig/libiconv.xcconfig
> +  postBuild = lib.optionalString stdenv.targetPlatform.isDarwin ''

I'd like to take this opportunity to ask the same question regarding the override here:

https://github.com/NixOS/nixpkgs/blob/d6b7d2bac8b90c4713526962fdbf7bb5562072b5/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix#L61-L69
