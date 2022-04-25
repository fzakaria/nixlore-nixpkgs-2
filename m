From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] libpipeline: apply gnulib.passthru.longdouble-redirect-patch
Date: Mon, 25 Apr 2022 07:27:14 +0000
Message-ID: <170215.patch.e2d44f67370b@nixpkgs.nixlore.dev>
In-Reply-To: <170215@nixpkgs.nixlore.dev>
References: <170215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170215/commits/e2d44f67370bbb497804efbf9c7bc0bfedd1adcd
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libpipeline/default.nix          | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libpipeline/default.nix b/pkgs/development/libraries/libpipeline/default.nix
index 3630980353a5..7cab0816147e 100644
--- a/pkgs/development/libraries/libpipeline/default.nix
+++ b/pkgs/development/libraries/libpipeline/default.nix
@@ -1,4 +1,7 @@
-{ lib, stdenv, fetchurl }:
+{ lib, stdenv, fetchurl
+, gnulib
+, runCommand
+, patchutils }:
 
 stdenv.mkDerivation rec {
   pname = "libpipeline";
@@ -9,7 +12,18 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-uLRRlJiQIqeewTF/ZKKnWxVRsqVb6gb2dwTLKi5GkLA=";
   };
 
-  patches = lib.optionals stdenv.isDarwin [ ./fix-on-osx.patch ];
+  patches = lib.optionals stdenv.isDarwin [
+    ./fix-on-osx.patch
+  ] ++ [
+    (runCommand "longdouble-redirect-patch-extraPrefix" {} ''
+      ${patchutils}/bin/filterdiff \
+        --strip=1 \
+        --addoldprefix=a/gl/ \
+        --addnewprefix=b/gl/ \
+        ${gnulib.passthru.longdouble-redirect-patch} \
+        > $out
+    '')
+  ];
 
   meta = with lib; {
     homepage = "http://libpipeline.nongnu.org";
