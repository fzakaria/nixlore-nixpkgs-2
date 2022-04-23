From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vigra: fix c++17 deprecated uses
Date: Sat, 23 Apr 2022 16:42:01 +0000
Message-ID: <169969.patch.dd6725786407@nixpkgs.nixlore.dev>
In-Reply-To: <169969@nixpkgs.nixlore.dev>
References: <169969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169969/commits/dd672578640773ebc74732d7f397dcc041ec85b8
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/development/libraries/vigra/default.nix | 21 ++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/vigra/default.nix b/pkgs/development/libraries/vigra/default.nix
index a4371e7d1a54..0fa37283400f 100644
--- a/pkgs/development/libraries/vigra/default.nix
+++ b/pkgs/development/libraries/vigra/default.nix
@@ -2,6 +2,7 @@
 , stdenv
 , fetchFromGitHub
 , fetchurl
+, fetchpatch
 , boost
 , cmake
 , fftw
@@ -31,13 +32,21 @@ stdenv.mkDerivation rec {
 
   NIX_CFLAGS_COMPILE = "-I${ilmbase.dev}/include/OpenEXR";
 
-  # Fixes compilation with clang (on darwin) see https://github.com/ukoethe/vigra/issues/414
-  patches =
-    let clangPatch = fetchurl {
+
+  patches = [
+    # Fixes compilation with clang (on darwin) see https://github.com/ukoethe/vigra/issues/414
+    (fetchpatch {
+      name = "clangPatch";
       url = "https://github.com/ukoethe/vigra/commit/81958d302494e137f98a8b1d7869841532f90388.patch";
-      sha256 = "1i1w6smijgb5z8bg9jaq84ccy00k2sxm87s37lgjpyix901gjlgi";
-    };
-    in [ clangPatch ];
+      hash = "sha256-UtV7cO5lMU1W7viMdcgMocHt7UWobqtA4+ivHztm8bs=";
+    })
+    #Fixes error: C++17 does not allow dynamic exception specifications
+    (fetchpatch {
+      name = "dynamicException";
+      url = "https://github.com/ukoethe/vigra/commit/dc730be49fc8def4304a651fa525e43b7754955e.patch";
+      hash = "sha256-2MFzqQCrdxWiINs4UzwSIVbfcmChawaBOJebtAW8MRA=";
+    })
+  ];
 
   nativeBuildInputs = [ cmake ];
   buildInputs = [
