From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libiconvReal: implement ABI compatibility on Darwin
Date: Wed, 21 Jun 2023 19:38:25 +0000
Message-ID: <238993.rc1237596826@nixpkgs.nixlore.dev>
In-Reply-To: <238993.rc1237339764@nixpkgs.nixlore.dev>
References: <238993@nixpkgs.nixlore.dev> <238993.rc1237339764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238993#discussion_r1237596826
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libiconv/default.nix b/pkgs/development/libraries/libiconv/default.nix
> @@ -28,8 +28,35 @@ stdenv.mkDerivation rec {
> [...]
> +      for iconv_h_in in iconv.h.in iconv.h.build.in; do
> +        substituteInPlace "include/$iconv_h_in" \
> +          --replace "#define iconv libiconv" "" \
> +          --replace "#define iconv_close libiconv_close" "" \
> +          --replace "#define iconv_open libiconv_open" "" \
> +          --replace "#define iconv_open_into libiconv_open_into" "" \
> +          --replace "#define iconvctl libiconvctl" "" \
> +          --replace "#define iconvlist libiconvlist" ""

Both glibc and Musl use the `iconv` prefix. The reason for the `libiconv` prefix in GNU libiconv is to allow it to be used on systems that provide their own implementations in libc. However, on Darwin, the system implementation is GNU libiconv, and it’s being (or will be) replaced with this version.

As far as I can tell, (almost?) all Linux packages in nixpkgs use `iconv` from libc (glibc or Musl). It’s possible a Darwin app might link both the system and the separate libiconv, but I’d like to see an actual example before attempting to support that use case. I’d had to add to Darwin’s maintenance load to support something no one actually does.
