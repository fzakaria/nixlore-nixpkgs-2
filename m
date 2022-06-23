From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] avahi: remove Qt 4 support
Date: Thu, 23 Jun 2022 08:10:34 +0000
Message-ID: <178690.patch.eb31cd04f1ac@nixpkgs.nixlore.dev>
In-Reply-To: <178690@nixpkgs.nixlore.dev>
References: <178690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178690/commits/eb31cd04f1ac7aaa7d0f95cad42d36e148ebec23
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/libraries/avahi/default.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/libraries/avahi/default.nix b/pkgs/development/libraries/avahi/default.nix
index 7ab9220be71e..e24217434557 100644
--- a/pkgs/development/libraries/avahi/default.nix
+++ b/pkgs/development/libraries/avahi/default.nix
@@ -14,8 +14,6 @@
 , nixosTests
 , gtk3Support ? false
 , gtk3 ? null
-, qt4 ? null
-, qt4Support ? false
 , qt5 ? null
 , qt5Support ? false
 , withLibdnssdCompat ? false
@@ -23,8 +21,6 @@
 , withPython ? false
 }:
 
-assert qt4Support -> qt4 != null;
-
 stdenv.mkDerivation rec {
   pname = "avahi${lib.optionalString withLibdnssdCompat "-compat"}";
   version = "0.8";
@@ -63,8 +59,6 @@ stdenv.mkDerivation rec {
     XMLParser
   ]) ++ lib.optionals gtk3Support [
     gtk3
-  ] ++ lib.optionals qt4Support [
-    qt4
   ] ++ lib.optionals qt5Support [
     qt5
   ];
@@ -81,7 +75,6 @@ stdenv.mkDerivation rec {
     # Use non-deprecated path https://github.com/lathiat/avahi/pull/376
     "--with-dbus-sys=${placeholder "out"}/share/dbus-1/system.d"
     (lib.enableFeature gtk3Support "gtk3")
-    (lib.enableFeature qt4Support "qt4")
     (lib.enableFeature qt5Support "qt5")
     (lib.enableFeature withPython "python")
     "--localstatedir=/var"
