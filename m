From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s9fes: cleanup
Date: Sat, 24 Jul 2021 17:08:48 +0000
Message-ID: <131366.patch.fd828ac4f5d4@nixpkgs.nixlore.dev>
In-Reply-To: <131366@nixpkgs.nixlore.dev>
References: <131366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131366/commits/fd828ac4f5d413c80f24e927d9608788b47b7603
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/s9fes/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/s9fes/default.nix b/pkgs/development/interpreters/s9fes/default.nix
index 7423e9f5f488..a05dde8f1f51 100644
--- a/pkgs/development/interpreters/s9fes/default.nix
+++ b/pkgs/development/interpreters/s9fes/default.nix
@@ -9,14 +9,15 @@ stdenv.mkDerivation rec {
   version = "20181205";
 
   src = fetchurl {
-    url = "http://www.t3x.org/s9fes/s9fes-${version}.tgz";
+    url = "https://www.t3x.org/s9fes/s9fes-${version}.tgz";
     sha256 = "sha256-Lp/akaDy3q4FmIE6x0fj9ae/SOD7tdsmzy2xdcCh13o=";
   };
 
   # Fix cross-compilation
   postPatch = ''
-    substituteInPlace Makefile --replace 'ar q' '${stdenv.cc.targetPrefix}ar q'
-    substituteInPlace Makefile --replace 'strip' '${stdenv.cc.targetPrefix}strip'
+    substituteInPlace Makefile \
+      --replace 'ar q' '${stdenv.cc.targetPrefix}ar q' \
+      --replace 'strip' '${stdenv.cc.targetPrefix}strip'
     ${lib.optionalString isCrossCompiling "substituteInPlace Makefile --replace ./s9 '${buildPackages.s9fes}/bin/s9'"}
   '';
 
