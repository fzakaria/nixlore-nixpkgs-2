From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libiconvReal: implement ABI compatibility on Darwin
Date: Wed, 21 Jun 2023 19:06:10 +0000
Message-ID: <238993.rc1237503498@nixpkgs.nixlore.dev>
In-Reply-To: <238993.rc1237108135@nixpkgs.nixlore.dev>
References: <238993@nixpkgs.nixlore.dev> <238993.rc1237108135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238993#discussion_r1237503498
X-GitHub-Login: reckenrode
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

Both should be `hostPlatform`. I’ll submit a separate PR to fix the 11.0 stdenv definition and push an update to fix this one. Thanks for the feedback both of you.
