From: "Maisem Ali" <maisem@tailscale.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nsis: enable builds on darwin.
Date: Tue, 27 Apr 2021 17:36:13 +0000
Message-ID: <120903.patch.2cb6100481aa@nixpkgs.nixlore.dev>
In-Reply-To: <120903@nixpkgs.nixlore.dev>
References: <120903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120903/commits/2cb6100481aa7728403b597ab0855a4cb6259856
X-GitHub-Login: maisem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/nsis/default.nix | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/nsis/default.nix b/pkgs/development/tools/nsis/default.nix
index 2d3f54bbf75b..a877e9675873 100644
--- a/pkgs/development/tools/nsis/default.nix
+++ b/pkgs/development/tools/nsis/default.nix
@@ -3,6 +3,7 @@
 , fetchzip
 , sconsPackages
 , zlib
+, libiconv
 }:
 
 stdenv.mkDerivation rec {
@@ -28,22 +29,26 @@ stdenv.mkDerivation rec {
   '';
 
   nativeBuildInputs = [ sconsPackages.scons_3_1_2 ];
-  buildInputs = [ zlib ];
+  buildInputs = [ zlib libiconv ];
+
+  preBuild = (if stdenv.isLinux then ''
+    sconsFlagsArray+=("PATH=$PATH")
+  '' else "") + ''
+    mkdir -p $out/tmp/include
+    cp ${zlib.dev}/include/* $out/tmp/include
+    cp ${libiconv}/include/* $out/tmp/include
+    sconsFlagsArray+=("APPEND_CPPPATH=$out/tmp/include")
+  '';
 
   sconsFlags = [
     "SKIPSTUBS=all"
     "SKIPPLUGINS=all"
     "SKIPUTILS=all"
     "SKIPMISC=all"
-    "APPEND_CPPPATH=${zlib.dev}/include"
     "APPEND_LIBPATH=${zlib}/lib"
     "NSIS_CONFIG_CONST_DATA=no"
   ];
 
-  preBuild = ''
-    sconsFlagsArray+=("PATH=$PATH")
-  '';
-
   prefixKey = "PREFIX=";
   installTargets = [ "install-compiler" ];
 
@@ -51,7 +56,7 @@ stdenv.mkDerivation rec {
     description = "A free scriptable win32 installer/uninstaller system that doesn't suck and isn't huge";
     homepage = "https://nsis.sourceforge.io/";
     license = licenses.zlib;
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
     maintainers = with maintainers; [ pombeirp ];
   };
 }
