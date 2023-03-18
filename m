From: "superwhiskers" <whiskerdev@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] moarvm: 2022.07 -> 2023.02
Date: Sat, 18 Mar 2023 01:36:50 +0000
Message-ID: <221745.patch.ac5ad78aba3c@nixpkgs.nixlore.dev>
In-Reply-To: <221745@nixpkgs.nixlore.dev>
References: <221745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221745/commits/ac5ad78aba3c1217b389ac6f748e7cde765c94e6
X-GitHub-Login: superwhiskers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/rakudo/moarvm.nix | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/interpreters/rakudo/moarvm.nix b/pkgs/development/interpreters/rakudo/moarvm.nix
index 7c8bedfd303f..ca31f0305b97 100644
--- a/pkgs/development/interpreters/rakudo/moarvm.nix
+++ b/pkgs/development/interpreters/rakudo/moarvm.nix
@@ -1,7 +1,6 @@
 { lib
 , stdenv
 , fetchurl
-, fetchpatch
 , perl
 , CoreServices
 , ApplicationServices
@@ -9,23 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "moarvm";
-  version = "2022.07";
+  version = "2023.02";
 
   src = fetchurl {
     url = "https://moarvm.org/releases/MoarVM-${version}.tar.gz";
-    hash = "sha256-M37wTRb4JvmUZcZTuSAGAo/iIL5o09z9BylhL09rW0Y=";
+    hash = "sha256-Z+IU1E1fYmeHyn8EQkBDpjkwikOnd3tvpBkmtyQODcU=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "mimalloc-older-macos-fixes.patch";
-      url = "https://github.com/microsoft/mimalloc/commit/40e0507a5959ee218f308d33aec212c3ebeef3bb.patch";
-      stripLen = 1;
-      extraPrefix = "3rdparty/mimalloc/";
-      sha256 = "1gcbn1850vy7xzalhn9ffnsg6x1ywi3fmnxvnal3m6lmb4kz5kb1";
-    })
-  ];
-
   postPatch = ''
     patchShebangs .
   '' + lib.optionalString stdenv.isDarwin ''
