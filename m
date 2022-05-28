From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] authy: 2.1.0 -> 2.2.0
Date: Sat, 28 May 2022 22:12:30 +0000
Message-ID: <175206.patch.260b1e4adda1@nixpkgs.nixlore.dev>
In-Reply-To: <175206@nixpkgs.nixlore.dev>
References: <175206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175206/commits/260b1e4adda10480203de212dc54b9d101679756
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We no longer need to hold back electron.
---
 pkgs/applications/misc/authy/default.nix | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/misc/authy/default.nix b/pkgs/applications/misc/authy/default.nix
index 1dfe075fa840..6d99ada71c2e 100644
--- a/pkgs/applications/misc/authy/default.nix
+++ b/pkgs/applications/misc/authy/default.nix
@@ -6,7 +6,7 @@
 , cairo
 , cups
 , dbus
-, electron_9
+, electron
 , expat
 , fetchurl
 , gdk-pixbuf
@@ -15,8 +15,10 @@
 , lib
 , libappindicator-gtk3
 , libdbusmenu-gtk3
+, libdrm
 , libuuid
 , makeWrapper
+, mesa
 , nspr
 , nss
 , pango
@@ -26,16 +28,11 @@
 , xorg
 }:
 
-let
-  # Currently only works with electron 9
-  electron = electron_9;
-in
-
 stdenv.mkDerivation rec {
   pname = "authy";
   # curl -H 'X-Ubuntu-Series: 16' 'https://api.snapcraft.io/api/v1/snaps/details/authy?channel=stable' | jq '.download_url,.version'
-  version = "2.1.0";
-  rev = "9";
+  version = "2.2.0";
+  rev = "10";
 
   buildInputs = [
     alsa-lib
@@ -51,7 +48,9 @@ stdenv.mkDerivation rec {
     gtk3
     libappindicator-gtk3
     libdbusmenu-gtk3
+    libdrm
     libuuid
+    mesa # for libgbm
     nspr
     nss
     pango
@@ -73,7 +72,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://api.snapcraft.io/api/v1/snaps/download/H8ZpNgIoPyvmkgxOWw5MSzsXK1wRZiHn_${rev}.snap";
-    sha256 = "sha256-RxjxOYrbneVctyTJTMvoN/UdREohaZWb1kTdEeI6mUU=";
+    sha256 = "sha256-sB9/fVV/qp+DfjxpvzIUHsLkeEu35i2rEv1/JYMytG8=";
   };
 
   nativeBuildInputs = [ autoPatchelfHook makeWrapper squashfsTools ];
