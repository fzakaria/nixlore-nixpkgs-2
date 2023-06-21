From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libiconvReal: implement ABI compatibility on Darwin
Date: Wed, 21 Jun 2023 21:08:33 +0000
Message-ID: <238993.rc1237698668@nixpkgs.nixlore.dev>
In-Reply-To: <238993.rc1237339764@nixpkgs.nixlore.dev>
References: <238993@nixpkgs.nixlore.dev> <238993.rc1237339764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238993#discussion_r1237698668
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

My suggestion is to call it e.g. `useLibcAbi`, default it to `false`, and then adjust `all-packages.nix` in this manner:

```diff
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cca76287015..69426ff28d1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22372,9 +22372,7 @@ with pkgs;
       then libcIconv (if stdenv.hostPlatform != stdenv.buildPlatform
         then libcCross
         else stdenv.cc.libc)
-    else if stdenv.hostPlatform.isDarwin
-      then darwin.libiconv
-    else libiconvReal;
+    else libiconvReal.override { useLibcAbi = true; };
 
   libcIconv = libc: let
     inherit (libc) pname version;
```

Advantages: one fewer Darwin-specific conditional, might fix issues on other platforms that currently use `libiconvReal` here with probably the wrong ABI for the use-case, keeps the comment above it accurate ("We also provide `libiconvReal`, which will always be a standalone libiconv, just in case you want it regardless of platform." – I think if we provide something called `libiconvReal` with this documentation it should match the API/ABI of the actual standalone libiconv, so if we do something other than this I think we need to change the name and comment. But it seems fine to me to just do the override in `libiconv`'s definition, because it expresses what we want from it.)
