From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libiconvReal: implement ABI compatibility on Darwin
Date: Wed, 21 Jun 2023 20:02:37 +0000
Message-ID: <238993.rc1237618984@nixpkgs.nixlore.dev>
In-Reply-To: <238993.rc1237339764@nixpkgs.nixlore.dev>
References: <238993@nixpkgs.nixlore.dev> <238993.rc1237339764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238993#discussion_r1237618984
X-GitHub-Login: emilazy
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

Aha, makes sense. I just worry about having the same `pkgs.libiconvReal` with different behaviour across platforms, even though it's probably not going to come up. How would you feel about adding a `forDarwinStdenv` (or whatever) option to the package to conditionalize this logic on, and setting that in the `pkgs.libiconv` logic rather than changing `pkgs.libiconvReal` directly?
