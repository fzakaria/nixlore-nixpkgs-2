From: =?utf-8?q?Philipp_Steinpa=C3=9F?= <philipp@xndr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] BROKEN gnunet-gtk: 0.13.1 -> 0.14.0
Date: Sun, 15 Nov 2020 12:04:28 +0000
Message-ID: <103896.patch.ea81dc5feb78@nixpkgs.nixlore.dev>
In-Reply-To: <103896@nixpkgs.nixlore.dev>
References: <103896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103896/commits/ea81dc5feb78dbad57e8d0d186c9b999ea525a4e
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/p2p/gnunet/gtk.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/p2p/gnunet/gtk.nix b/pkgs/applications/networking/p2p/gnunet/gtk.nix
index 4090814b3da8..6a3d4ba7bd5e 100644
--- a/pkgs/applications/networking/p2p/gnunet/gtk.nix
+++ b/pkgs/applications/networking/p2p/gnunet/gtk.nix
@@ -5,6 +5,8 @@
 , gtk3
 , libextractor
 , libgcrypt
+, libqrencode
+, libunique3
 , libxml2
 , pkg-config
 , wrapGAppsHook
@@ -12,11 +14,11 @@
 
 stdenv.mkDerivation rec {
   pname = "gnunet-gtk";
-  version = "0.13.1";
+  version = "0.14.0";
 
   src = fetchurl {
     url = "mirror://gnu/gnunet/${pname}-${version}.tar.gz";
-    sha256 = "1zdzgq16h77w6ybwg3lqjsjr965np6iqvncqvkbj07glqd4wss0j";
+    sha256 = "sha256-ipMSf2GxpEwkhcTJx94xOZ7bI7nCXZptaSf4QlY9LKM=";
   };
 
   nativeBuildInputs= [
@@ -31,10 +33,14 @@ stdenv.mkDerivation rec {
     gtk3
     libextractor
     libgcrypt
+    libqrencode
+    libunique3
     libxml2
   ];
 
   patchPhase = "patchShebangs pixmaps/icon-theme-installer";
+  GNUNET_CFLAGS="${gnunet}/include";
+  configureFlags = "--with-gnutls=${gnutls}";
 
   meta = gnunet.meta // {
     description = "GNUnet GTK User Interface";
