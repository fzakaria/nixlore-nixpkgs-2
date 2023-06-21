From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libiconvReal: implement ABI compatibility on Darwin
Date: Wed, 21 Jun 2023 23:13:16 +0000
Message-ID: <238993.rc1237811529@nixpkgs.nixlore.dev>
In-Reply-To: <238993.rc1237339764@nixpkgs.nixlore.dev>
References: <238993@nixpkgs.nixlore.dev> <238993.rc1237339764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238993#discussion_r1237811529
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

As discussed on Matrix, I’d like to keep the change conservative and targeted at Darwin for now. Other platforms may have their own iconv implementation, so it would be a misnomer to call that the “libc ABI”. I also don’t want to propagate Darwin’s quirk in reexporting `libcharset`. At least for now, I’ll be keeping the name but defaulting it to `false`.

When it comes time to switch Darwin to this implementation, the definition of `libiconv` can be updated to `libiconvReal.override { enableDarwinABICompat = true; }`. That will require updates to a few other packages that reference darwin.libiconv directly and the implementation of a deprecation mechanism for the `darwin` attrset.

Thanks for the feedback! I’ve pushed a commit that defaults this to off.
