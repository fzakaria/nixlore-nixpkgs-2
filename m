From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnfc: Support static builds
Date: Thu, 13 Jul 2023 19:30:42 +0000
Message-ID: <243328.patch.459faf9abe08@nixpkgs.nixlore.dev>
In-Reply-To: <243328@nixpkgs.nixlore.dev>
References: <243328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243328/commits/459faf9abe083026fb53c5f04729e23f8c4c6495
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libnfc/default.nix | 20 ++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libnfc/default.nix b/pkgs/development/libraries/libnfc/default.nix
index 88bc909ea0e6..475b5e9354be 100644
--- a/pkgs/development/libraries/libnfc/default.nix
+++ b/pkgs/development/libraries/libnfc/default.nix
@@ -1,10 +1,12 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, fetchpatch
 , libusb-compat-0_1
 , readline
 , cmake
 , pkg-config
+, static ? false
 }:
 
 stdenv.mkDerivation rec {
@@ -18,6 +20,15 @@ stdenv.mkDerivation rec {
     sha256 = "5gMv/HajPrUL/vkegEqHgN2d6Yzf01dTMrx4l34KMrQ=";
   };
 
+  patches = [
+    # From: https://github.com/nfc-tools/libnfc/pull/595
+    (fetchpatch {
+      name = "libnfc-Enable-selection-of-static-vs-shared-builds.patch";
+      url = "https://github.com/kino-dome/libnfc/commit/992f1c56ca7663357911c24843834a88ef98d8dc.patch";
+      hash = "sha256:1q74nylxpmbw3iqxdi24kra4bfx7gjx1v0i0nzb1jkpp15580hp1";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -32,9 +43,12 @@ stdenv.mkDerivation rec {
     "sysconfdir=/etc"
   ];
 
-  cmakeFlags = lib.optionals stdenv.isDarwin [
-    "-DLIBNFC_DRIVER_PN532_I2C=OFF"
-    "-DLIBNFC_DRIVER_PN532_SPI=OFF"
+  cmakeFlags = lib.concatLists [
+    (lib.optionals stdenv.isDarwin [
+      "-DLIBNFC_DRIVER_PN532_I2C=OFF"
+      "-DLIBNFC_DRIVER_PN532_SPI=OFF"
+    ])
+    (lib.optional (!static) "-DBUILD_SHARED_LIBS:BOOL=ON")
   ];
 
   meta = with lib; {
