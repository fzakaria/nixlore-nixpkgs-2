From: "midchildan" <git@midchildan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] fixup! webkitgtk: build MiniBrowser
Date: Mon, 07 Jun 2021 17:38:08 +0000
Message-ID: <126101.patch.0fc44f0f9d3b@nixpkgs.nixlore.dev>
In-Reply-To: <126101@nixpkgs.nixlore.dev>
References: <126101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126101/commits/0fc44f0f9d3bc5449fce22072328aa1494e0725e
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/webkitgtk/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
index 518a771ef2a8..05b9245228d8 100644
--- a/pkgs/development/libraries/webkitgtk/default.nix
+++ b/pkgs/development/libraries/webkitgtk/default.nix
@@ -63,6 +63,7 @@
 
 assert enableGeoLocation -> geoclue2 != null;
 
+# NOTE: Run $out/libexec/MiniBrowser to test changes for this package
 stdenv.mkDerivation rec {
   pname = "webkitgtk";
   version = "2.32.1";
@@ -203,9 +204,11 @@ stdenv.mkDerivation rec {
   cmakeFlags = [
     "-DENABLE_INTROSPECTION=ON"
     "-DPORT=GTK"
+    "-DENABLE_MINIBROWSER=ON"
     "-DUSE_LIBHYPHEN=OFF"
     "-DUSE_WPE_RENDERER=OFF"
     "-DENABLE_MINIBROWSER=ON"
+    "-DLIBEXEC_INSTALL_DIR=${placeholder "out"}/libexec/webkit2gtk"
   ] ++ lib.optionals stdenv.isDarwin [
     "-DENABLE_GAMEPAD=OFF"
     "-DENABLE_GTKDOC=OFF"
@@ -230,10 +233,8 @@ stdenv.mkDerivation rec {
     sed 43i'#include <CommonCrypto/CommonCryptor.h>' -i Source/WTF/wtf/RandomDevice.cpp
   '';
 
-  postInstall = ''
-    mv $out/libexec/MiniBrowser $out/bin/MiniBrowser
-    gappsWrapperArgsHook # FIXME: currently runs at preFixup
-    wrapGApp $out/bin/MiniBrowser --argv0 MiniBrowser
+  postFixup = ''
+    wrapGApp $out/libexec/webkit2gtk/MiniBrowser --argv0 MiniBrowser
   '';
 
   doCheck = true;
