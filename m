From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_transmission:_3.00_=E2=86=92_4.0.2?=
Date: Fri, 17 Mar 2023 02:13:56 +0000
Message-ID: <221582.patch.73b4d5f35328@nixpkgs.nixlore.dev>
In-Reply-To: <221582@nixpkgs.nixlore.dev>
References: <221582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221582/commits/73b4d5f35328c99c8b2f23285c0a146aa609d90a
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/p2p/transmission/default.nix   | 28 +++++++++----------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/networking/p2p/transmission/default.nix b/pkgs/applications/networking/p2p/transmission/default.nix
index 8f44d79f817d..81451704b46a 100644
--- a/pkgs/applications/networking/p2p/transmission/default.nix
+++ b/pkgs/applications/networking/p2p/transmission/default.nix
@@ -13,6 +13,7 @@
 , pcre
 , libb64
 , libutp
+, libpsl
 , miniupnpc
 , dht
 , libnatpmp
@@ -20,10 +21,14 @@
   # Build options
 , enableGTK3 ? false
 , gtk3
+, gtkmm3
+, glibmm
 , xorg
 , wrapGAppsHook
 , enableQt ? false
+, qtVersion ? 6
 , qt5
+, qt6
 , nixosTests
 , enableSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd
 , enableDaemon ? true
@@ -33,7 +38,8 @@
 }:
 
 let
-  version = "3.00";
+  version = "4.0.2";
+  qt = if (qtVersion == 6) then qt6 else qt5;
 
 in stdenv.mkDerivation {
   pname = "transmission";
@@ -43,18 +49,10 @@ in stdenv.mkDerivation {
     owner = "transmission";
     repo = "transmission";
     rev = version;
-    sha256 = "0ccg0km54f700x9p0jsnncnwvfnxfnxf7kcm7pcx1cj0vw78924z";
+    sha256 = "sha256-DaaJnnWEZOl6zLVxgg+U8C5ztv7Iq0wJ9yle0Gxwybc=";
     fetchSubmodules = true;
   };
 
-  patches = [
-    # fix build with openssl 3.0
-    (fetchurl {
-      url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/net-p2p/transmission/files/transmission-3.00-openssl-3.patch";
-      hash = "sha256-peVrkGck8AfbC9uYNfv1CIu1alIewpca7A6kRXjVlVs=";
-    })
-  ];
-
   outputs = [ "out" "apparmor" ];
 
   cmakeFlags =
@@ -75,7 +73,7 @@ in stdenv.mkDerivation {
     cmake
   ]
   ++ lib.optionals enableGTK3 [ wrapGAppsHook ]
-  ++ lib.optionals enableQt [ qt5.wrapQtAppsHook ]
+  ++ lib.optionals enableQt [ qt.wrapQtAppsHook ]
   ;
 
   buildInputs = [
@@ -89,9 +87,11 @@ in stdenv.mkDerivation {
     miniupnpc
     dht
     libnatpmp
+    libpsl
   ]
-  ++ lib.optionals enableQt [ qt5.qttools qt5.qtbase ]
-  ++ lib.optionals enableGTK3 [ gtk3 xorg.libpthreadstubs ]
+  ++ lib.optionals enableQt [ qt.qttools qt.qtbase qt.qtsvg ]
+  ++ lib.optionals (enableQt && stdenv.isLinux) [ qt.qtwayland ]
+  ++ lib.optionals enableGTK3 [ gtk3 gtkmm3 glibmm xorg.libpthreadstubs ]
   ++ lib.optionals enableSystemd [ systemd ]
   ++ lib.optionals stdenv.isLinux [ inotify-tools ]
   ++ lib.optionals stdenv.isDarwin [ libiconv ];
@@ -105,7 +105,7 @@ in stdenv.mkDerivation {
       include <abstractions/nameservice>
       include <abstractions/ssl_certs>
       include "${apparmorRulesFromClosure { name = "transmission-daemon"; } ([
-        curl libevent openssl pcre zlib libnatpmp miniupnpc
+        curl libevent openssl pcre zlib libnatpmp miniupnpc libpsl
       ] ++ lib.optionals enableSystemd [ systemd ]
         ++ lib.optionals stdenv.isLinux [ inotify-tools ]
       )}"
