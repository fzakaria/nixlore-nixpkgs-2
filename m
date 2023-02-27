From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gmic-qt: fix build with 3.2.1
Date: Mon, 27 Feb 2023 12:50:44 +0000
Message-ID: <218074.c1446270979@nixpkgs.nixlore.dev>
In-Reply-To: <218074@nixpkgs.nixlore.dev>
References: <218074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218074#issuecomment-1446270979
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @lilyinstarlight, thank you for this PR. I am facing a crash with this version as explained in [GreycLab/gmic#437](https://github.com/GreycLab/gmic/issues/437) It might be a fftw issue or gmic issue. The recommendation from gmic dev is to build gmic with `-fsanitize=address` and using `make debug`. Could you help with this? Can I modify the gmic default.nix to get it to do `make build`? Is that an option of mkDerivation?

I manually added the debug flags in a sketchy way and used the `keepDebugInfo` stdenv adapter, and I posted the ASAN output on your G'MIC issue thread. If you want to mess with the debug build too, I've posted the diff to the derivation here:

Debug derivation diff
```diff
diff --git a/pkgs/tools/graphics/gmic/default.nix b/pkgs/tools/graphics/gmic/default.nix
index 68d07ed734b..eb1597518d6 100644
--- a/pkgs/tools/graphics/gmic/default.nix
+++ b/pkgs/tools/graphics/gmic/default.nix
@@ -23,9 +23,12 @@
 , coreutils
 , jq
 , gmic-qt
+# TODO: DEBUG
+, stdenvAdapters
 }:
 
-stdenv.mkDerivation rec {
+# TODO: DEBUG
+(stdenvAdapters.keepDebugInfo stdenv).mkDerivation rec {
   pname = "gmic";
   version = "3.2.1";
 
@@ -77,7 +80,14 @@ stdenv.mkDerivation rec {
     "-DENABLE_CURL=OFF"
     "-DENABLE_DYNAMIC_LINKING=ON"
     "-DUSE_SYSTEM_CIMG=ON"
+    # TODO: DEBUG
+    "-DCMAKE_BUILD_TYPE=Debug"
   ];
+  # TODO: DEBUG
+  ninjaFlags = [ "-v" ];
+  CFLAGS="-pedantic -Dcimg_verbosity=3 -Dcimg_strict_warnings -g -fsanitize=address";
+  CXXFLAGS="-pedantic -Dcimg_verbosity=3 -Dcimg_strict_warnings -g -fsanitize=address";
+  dontStrip = true;
 
   postPatch = ''
     # TODO: build from source
```
