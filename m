From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] botan2: refactor
Date: Mon, 27 Jun 2022 07:10:07 +0000
Message-ID: <179301.patch.ce9a17a0a359@nixpkgs.nixlore.dev>
In-Reply-To: <179301@nixpkgs.nixlore.dev>
References: <179301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179301/commits/ce9a17a0a359356a192d42991eabf5c25778d4d3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/botan/generic.nix | 42 +++++++++++++++++---
 1 file changed, 37 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/botan/generic.nix b/pkgs/development/libraries/botan/generic.nix
index 8e053581e88b..6fb68ce8ce5b 100644
--- a/pkgs/development/libraries/botan/generic.nix
+++ b/pkgs/development/libraries/botan/generic.nix
@@ -1,4 +1,13 @@
-{ lib, stdenv, fetchurl, python3, bzip2, zlib, gmp, boost
+{ lib
+, stdenv
+, fetchurl
+, boost
+, bzip2
+, gmp
+, python3
+, sqlite
+, xz
+, zlib
 # Passed by version specific builders
 , baseVersion, revision, hash
 , sourceExtension ? "tar.xz"
@@ -29,13 +38,35 @@ stdenv.mkDerivation rec {
   patches = extraPatches;
   inherit postPatch;
 
-  nativeBuildInputs = [ python3 ];
-  buildInputs = [ bzip2 zlib gmp boost ]
-    ++ lib.optionals stdenv.isDarwin [ CoreServices Security ];
+  nativeBuildInputs = [
+    python3
+  ];
+
+  buildInputs = [
+    boost
+    bzip2
+    gmp
+    sqlite
+    xz
+    zlib
+  ] ++ lib.optionals stdenv.isDarwin [
+    CoreServices
+    Security
+  ];
 
   configurePhase = ''
     runHook preConfigure
-    python configure.py --prefix=$out --with-bzip2 --with-zlib ${extraConfigureFlags}${lib.optionalString stdenv.cc.isClang " --cc=clang"} ${lib.optionalString stdenv.hostPlatform.isAarch64 " --cpu=aarch64"}
+    python configure.py \
+      --prefix=$out \
+      --with-boost \
+      --with-bzip2 \
+      --with-lzma \
+      --with-sqlite3 \
+      --with-zlib \
+      --with-os-features=getrandom,getentropy \
+      ${lib.optionalString stdenv.cc.isClang "--cc=clang"} \
+      ${lib.optionalString stdenv.hostPlatform.isAarch64 "--cpu=aarch64"} \
+      ${extraConfigureFlags}
     runHook postConfigure
   '';
 
@@ -56,6 +87,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Cryptographic algorithms library";
+    homepage = "https://botan.randombit.net/";
     maintainers = with maintainers; [ raskin thillux ];
     platforms = platforms.unix;
     license = licenses.bsd2;
