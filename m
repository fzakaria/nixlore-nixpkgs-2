From: "adarshb20" <adarshb@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] update arangodb config to 9.3
Date: Tue, 15 Nov 2022 12:36:52 +0000
Message-ID: <201310.patch.5b704969282c@nixpkgs.nixlore.dev>
In-Reply-To: <201310@nixpkgs.nixlore.dev>
References: <201310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201310/commits/5b704969282c033c7b66ade2ac4793471e008255
X-GitHub-Login: adarshb20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/arangodb/default.nix | 52 +++++++++----------------
 1 file changed, 19 insertions(+), 33 deletions(-)

diff --git a/pkgs/servers/nosql/arangodb/default.nix b/pkgs/servers/nosql/arangodb/default.nix
index d9f1892beca9..cf2738af1813 100644
--- a/pkgs/servers/nosql/arangodb/default.nix
+++ b/pkgs/servers/nosql/arangodb/default.nix
@@ -1,7 +1,7 @@
-{ stdenv, lib, fetchFromGitHub, openssl, zlib, cmake, python2, perl, snappy, lzo, which, catch2, catch }:
+{ stdenv, lib, fetchFromGitHub, openssl, zlib, cmake, python3, perl, snappy, lzo, which, gcc10Stdenv}:
 
 let
-  common = { version, sha256 }: stdenv.mkDerivation {
+  common = { version, sha256 }: gcc10Stdenv.mkDerivation {
     pname = "arangodb";
     inherit version;
 
@@ -12,33 +12,28 @@ let
       inherit sha256;
     };
 
-    nativeBuildInputs = [ cmake python2 perl which ];
-    buildInputs = [ openssl zlib snappy lzo ];
+    nativeBuildInputs = [ cmake python3 perl which ];
+    buildInputs = [ openssl zlib snappy lzo];
 
     # prevent failing with "cmake-3.13.4/nix-support/setup-hook: line 10: ./3rdParty/rocksdb/RocksDBConfig.cmake.in: No such file or directory"
-    dontFixCmake       =                     lib.versionAtLeast version "3.5";
-    NIX_CFLAGS_COMPILE = lib.optionalString (lib.versionAtLeast version "3.5") "-Wno-error";
-    preConfigure       = lib.optionalString (lib.versionAtLeast version "3.5") "patchShebangs utils";
+    dontFixCmake       = true;
+    NIX_CFLAGS_COMPILE = "-Wno-error -Wno-extra -Wno-suggest-override -Wno-missing-attributes";
+    preConfigure       = "patchShebangs utils";
 
-    postPatch = ''
-      sed -ie 's!/bin/echo!echo!' 3rdParty/V8/v*/gypfiles/*.gypi
+    enableParallelBuilding = true;
 
+    postPatch = ''
+      sed -ie 's!/bin/echo!echo!' 3rdParty/V8/gypfiles/*.gypi
       # with nixpkgs, it has no sense to check for a version update
       substituteInPlace js/client/client.js --replace "require('@arangodb').checkAvailableVersions();" ""
       substituteInPlace js/server/server.js --replace "require('@arangodb').checkAvailableVersions();" ""
 
-      ${if (lib.versionOlder version "3.4") then ''
-        cp ${catch}/include/catch/catch.hpp 3rdParty/catch/catch.hpp
-      '' else if (lib.versionOlder version "3.5") then ''
-        cp ${catch2}/include/catch2/catch.hpp 3rdParty/catch/catch.hpp
-      '' else ''
-        (cd 3rdParty/boost/1.69.0 && patch -p1 < ${../../../development/libraries/boost/pthread-stack-min-fix.patch})
-      ''}
     '';
-
     cmakeFlags = [
-      # do not set GCC's -march=xxx based on builder's /proc/cpuinfo
-      "-DUSE_OPTIMIZE_FOR_ARCHITECTURE=OFF"
+      "-DCMAKE_BUILD_TYPE=RelWithDebInfo"
+      "-DUSE_MAINTAINER_MODE=off"
+      "-DUSE_GOOGLE_TESTS=off"
+      "-DUSE_OPTIMIZE_FOR_ARCHITECTURE=on"
       # also avoid using builder's /proc/cpuinfo
       "-DHAVE_SSE42=${if stdenv.hostPlatform.sse4_2Support then "ON" else "OFF"}"
       "-DASM_OPTIMIZATIONS=${if stdenv.hostPlatform.sse4_2Support then "ON" else "OFF"}"
@@ -52,17 +47,8 @@ let
       maintainers = [ maintainers.flosse ];
     };
   };
-in {
-  arangodb_3_3 = common {
-    version = "3.3.24";
-    sha256 = "18175789j4y586qvpcsaqxmw7d6vc3s29qm1fja5c7wzimx6ilyp";
-  };
-  arangodb_3_4 = common {
-    version = "3.4.8";
-    sha256 = "0vm94lf1i1vvs04vy68bkkv9q43rsaf1y3kfs6s3jcrs3ay0h0jn";
-  };
-  arangodb_3_5 = common {
-    version = "3.5.1";
-    sha256 = "1jw3j7vaq3xgkxiqg0bafn4b2169jq7f3y0l7mrpnrpijn77rkrv";
-  };
-}
+in
+  arangodb_9_3 {
+    version = "3.9.3";
+    sha256 = "078bs8m045ym0ka0n3n1wvzr8gri09bcs574kdzy8z3rrngvp82m";
+  }
