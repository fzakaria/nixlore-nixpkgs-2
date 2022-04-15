From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glib: fix warning in pkg-config for gio-2.0
Date: Fri, 15 Apr 2022 19:44:44 +0000
Message-ID: <168822.patch.0f97a16fca2b@nixpkgs.nixlore.dev>
In-Reply-To: <168822@nixpkgs.nixlore.dev>
References: <168822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168822/commits/0f97a16fca2b691ee49ba1d1db907ab7952373ca
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed the following log lines when debugging nextcloud-client:

--   Found gio-2.0, version 2.72.0
Package mount was not found in the pkg-config search path.
Perhaps you should add the directory containing `mount.pc'
to the PKG_CONFIG_PATH environment variable
Package 'mount', required by 'gio-2.0', not found
---
 pkgs/development/libraries/glib/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
index 386130cc6224..6bed117e8397 100644
--- a/pkgs/development/libraries/glib/default.nix
+++ b/pkgs/development/libraries/glib/default.nix
@@ -104,7 +104,6 @@ stdenv.mkDerivation rec {
     bash gnum4 # install glib-gettextize and m4 macros for other apps to use
   ] ++ optionals stdenv.isLinux [
     libselinux
-    util-linuxMinimal # for libmount
   ] ++ optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
     AppKit Carbon Cocoa CoreFoundation CoreServices Foundation
   ]) ++ optionals (stdenv.hostPlatform == stdenv.buildPlatform) [
@@ -129,7 +128,11 @@ stdenv.mkDerivation rec {
     ninja pkg-config perl python3 gettext gtk-doc docbook_xsl docbook_xml_dtd_45 libxml2
   ];
 
-  propagatedBuildInputs = [ zlib libffi gettext libiconv ];
+  propagatedBuildInputs = [
+    zlib libffi gettext libiconv
+  ] ++ optionals stdenv.isLinux [
+    util-linuxMinimal # for libmount
+  ];
 
   mesonFlags = [
     # Avoid the need for gobject introspection binaries in PATH in cross-compiling case.
