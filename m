From: "Maisem Ali" <maisem@tailscale.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] use symlinkJoin and optionals
Date: Tue, 27 Apr 2021 17:36:15 +0000
Message-ID: <120903.patch.117e02645b7b@nixpkgs.nixlore.dev>
In-Reply-To: <120903@nixpkgs.nixlore.dev>
References: <120903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120903/commits/117e02645b7b6fbcee4e7221eb4ccb4c36b21623
X-GitHub-Login: maisem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/nsis/default.nix | 23 +++++++++++++----------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/tools/nsis/default.nix b/pkgs/development/tools/nsis/default.nix
index 7ddbdea1c08b..cddc8b82f8f9 100644
--- a/pkgs/development/tools/nsis/default.nix
+++ b/pkgs/development/tools/nsis/default.nix
@@ -1,4 +1,6 @@
-{ lib, stdenv
+{ lib
+, stdenv
+, symlinkJoin
 , fetchurl
 , fetchzip
 , sconsPackages
@@ -29,26 +31,27 @@ stdenv.mkDerivation rec {
   '';
 
   nativeBuildInputs = [ sconsPackages.scons_3_1_2 ];
-  buildInputs = [ zlib libiconv ];
+  buildInputs = [ zlib ] ++ lib.optionals (stdenv.isDarwin) [ libiconv ];
 
-  preBuild = lib.optionalString stdenv.isLinux ''
-    sconsFlagsArray+=("PATH=$PATH")
-  '' + ''
-    mkdir -p $out/tmp/include
-    cp ${zlib.dev}/include/* $out/tmp/include
-    cp ${libiconv}/include/* $out/tmp/include
-    sconsFlagsArray+=("APPEND_CPPPATH=$out/tmp/include")
-  '';
+  nsisIncludes = symlinkJoin {
+    name = "includes";
+    paths = [zlib.dev] ++ lib.optionals (stdenv.isDarwin) [ libiconv ];
+  };
 
   sconsFlags = [
     "SKIPSTUBS=all"
     "SKIPPLUGINS=all"
     "SKIPUTILS=all"
     "SKIPMISC=all"
+    "APPEND_CPPPATH=${nsisIncludes}/include"
     "APPEND_LIBPATH=${zlib}/lib"
     "NSIS_CONFIG_CONST_DATA=no"
   ];
 
+  preBuild = lib.optionalString stdenv.isLinux ''
+    sconsFlagsArray+=("PATH=$PATH")
+  '';
+
   prefixKey = "PREFIX=";
   installTargets = [ "install-compiler" ];
 
