From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libfido2: split outputs & remove static archive
Date: Thu, 30 Dec 2021 16:33:46 +0000
Message-ID: <152743.patch.c05389b3c595@nixpkgs.nixlore.dev>
In-Reply-To: <152743@nixpkgs.nixlore.dev>
References: <152743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152743/commits/c05389b3c595e7ba9d103f5c0924fb3f00722c37
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This helps cut down the closure of depending programs by a tiny but. We
don't need the static library or the binaries in every closure of a
program that depends on the library. We can bring back the static
library as-needed (if needed).
---
 pkgs/development/libraries/libfido2/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libfido2/default.nix b/pkgs/development/libraries/libfido2/default.nix
index 13bbd246c64a..7e859db53c04 100644
--- a/pkgs/development/libraries/libfido2/default.nix
+++ b/pkgs/development/libraries/libfido2/default.nix
@@ -28,13 +28,17 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [
     "-DUDEV_RULES_DIR=${placeholder "out"}/etc/udev/rules.d"
-    "-DCMAKE_INSTALL_LIBDIR=lib"
+    "-DCMAKE_INSTALL_LIBDIR=${placeholder "lib"}/lib"
+    "-DBUILD_SHARED=ON"
+    "-DBUILD_STATIC=OFF"
   ] ++ lib.optionals stdenv.isDarwin [
     "-DUSE_HIDAPI=1"
   ] ++ lib.optionals stdenv.isLinux [
     "-DNFC_LINUX=1"
   ];
 
+  outputs = [ "out" "lib" "dev" ];
+
   meta = with lib; {
     description = ''
       Provides library functionality for FIDO 2.0, including communication with a device over USB.
