From: "Petter S. Storvik" <petterstorvik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] clpm: improvements from code review
Date: Wed, 27 Oct 2021 13:59:04 +0000
Message-ID: <143163.patch.8bf28c648992@nixpkgs.nixlore.dev>
In-Reply-To: <143163@nixpkgs.nixlore.dev>
References: <143163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143163/commits/8bf28c64899262af8d489529107aa8aeac608233
X-GitHub-Login: storvik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/tools/clpm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/clpm/default.nix b/pkgs/development/tools/clpm/default.nix
index 4d3a02be5896..c82f73c4f9b2 100644
--- a/pkgs/development/tools/clpm/default.nix
+++ b/pkgs/development/tools/clpm/default.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
     openssl
   ];
 
-  patchPhase = ''
+  postPatch = ''
     # patch cl-plus-ssl to ensure that it finds libssl and libcrypto
     sed 's|libssl.so|${openssl.out}/lib/libssl.so|' -i ext/cl-plus-ssl/src/reload.lisp
     sed 's|libcrypto.so|${openssl.out}/lib/libcrypto.so|' -i ext/cl-plus-ssl/src/reload.lisp
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
     runHook preInstall
 
     cd build/release-staging/dynamic/clpm-${version}*/
-    INSTALL_ROOT=$out/ sh install.sh
+    INSTALL_ROOT=$out/ bash install.sh
 
     runHook postInstall
   '';
@@ -62,6 +62,6 @@ stdenv.mkDerivation rec {
     homepage = "https://www.clpm.dev/";
     license = licenses.bsd2;
     maintainers = [ maintainers.petterstorvik ];
-    platforms = lib.platforms.linux;
+    platforms = platforms.linux;
   };
 }
