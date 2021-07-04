From: "Gabriel Ebner" <gebner@gebner.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] appleseed: only enable sse on x86_64
Date: Sun, 04 Jul 2021 15:37:29 +0000
Message-ID: <129248.patch.a2c2da2ff00d@nixpkgs.nixlore.dev>
In-Reply-To: <129248@nixpkgs.nixlore.dev>
References: <129248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129248/commits/a2c2da2ff00d367a463b5eba5e8b48a735b28fa4
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/appleseed/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/graphics/appleseed/default.nix b/pkgs/tools/graphics/appleseed/default.nix
index f4d0395d03ad..f6e3cf9c217d 100644
--- a/pkgs/tools/graphics/appleseed/default.nix
+++ b/pkgs/tools/graphics/appleseed/default.nix
@@ -1,4 +1,4 @@
-{ mkDerivation, lib, fetchFromGitHub, fetchpatch, cmake, boost, pkg-config,
+{ mkDerivation, stdenv, lib, fetchFromGitHub, fetchpatch, cmake, boost, pkg-config,
 eigen, libpng, python, openexr, openimageio2,
 opencolorio_1, xercesc, osl, makeWrapper, lz4
 }:
@@ -39,10 +39,9 @@ mkDerivation rec {
   cmakeFlags = [
     "-DINSTALL_TESTS=OFF"
     "-DWITH_BENCH=OFF" # installation fails
-    "-DUSE_SSE=ON"
-    "-DUSE_SSE42=ON"
     "-DUSE_STATIC_BOOST=OFF"
-  ];
+  ] ++ lib.optionals stdenv.hostPlatform.isx86_64 ([ "-DUSE_SSE=ON" ] ++
+      lib.optional stdenv.hostPlatform.sse4_2Support "-DUSE_SSE42=ON");
 
   meta = with lib; {
     description = "Open source, physically-based global illumination rendering engine";
