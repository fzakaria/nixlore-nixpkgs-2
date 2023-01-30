From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/61] talon: use binary openssl
Date: Mon, 30 Jan 2023 10:02:43 +0000
Message-ID: <213532.patch.d767a4d503e4@nixpkgs.nixlore.dev>
In-Reply-To: <213532@nixpkgs.nixlore.dev>
References: <213532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213532/commits/d767a4d503e4a20cd933b5585d290bbff4a9576a
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/accessibility/talon/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/accessibility/talon/default.nix b/pkgs/applications/accessibility/talon/default.nix
index a14b903ba9f3..c0048011001a 100644
--- a/pkgs/applications/accessibility/talon/default.nix
+++ b/pkgs/applications/accessibility/talon/default.nix
@@ -43,6 +43,7 @@
 , callPackage
 , useBinaryWav2letter ? true # large dependency
 , useBinarySkiaSharp ? true # large dependency
+, useBinaryOpenssl ? true # old version
 , pkgs
 }:
 
@@ -258,6 +259,7 @@ stdenv.mkDerivation rec {
     mkdir -p $out/share/applications
     mkdir -p $out/opt/talon
 
+    if false; then
     # openssl.out provides: libcrypto.so  libcrypto.so.3  libssl.so  libssl.so.3
     # but talon requires: libssl.so.1.1  libcrypto.so.1.1
     for f in \
@@ -268,11 +270,13 @@ stdenv.mkDerivation rec {
         --replace-needed libssl.so.1.1 libssl.so \
         --replace-needed libcrypto.so.1.1 libcrypto.so
     done
+    fi
 
     # copy binaries
     cp talon $out/bin
     ${if useBinarySkiaSharp then "cp lib/libSkiaSharp.so $out/lib" else ""}
     ${if useBinaryWav2letter then "cp lib/libw2l-o.so $out/lib" else ""}
+    ${if useBinaryOpenssl then "cp lib/libssl.so.1.1 lib/libcrypto.so.1.1 $out/lib" else ""}
 
     #rm -rf resources/python
     cp -r resources $out/opt/talon/resources
