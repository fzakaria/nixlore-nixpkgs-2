From: "Stephen Weinberg" <stephenmweinberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] transmission: 3.0.0 -> 4.0.2
Date: Sun, 19 Mar 2023 17:30:14 +0000
Message-ID: <222051.patch.0bcf375961f1@nixpkgs.nixlore.dev>
In-Reply-To: <222051@nixpkgs.nixlore.dev>
References: <222051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222051/commits/0bcf375961f1468f1064e1c95ec6e0e893e529fd
X-GitHub-Login: stephenmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This removes unneeded patches and adds a build time dependency on python.
---
 .../networking/p2p/transmission/default.nix      | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/networking/p2p/transmission/default.nix b/pkgs/applications/networking/p2p/transmission/default.nix
index 8f44d79f817d..312067cfdd2f 100644
--- a/pkgs/applications/networking/p2p/transmission/default.nix
+++ b/pkgs/applications/networking/p2p/transmission/default.nix
@@ -4,6 +4,7 @@
 , fetchurl
 , cmake
 , pkg-config
+, python3
 , openssl
 , curl
 , libevent
@@ -33,7 +34,7 @@
 }:
 
 let
-  version = "3.00";
+  version = "4.0.2";
 
 in stdenv.mkDerivation {
   pname = "transmission";
@@ -43,18 +44,10 @@ in stdenv.mkDerivation {
     owner = "transmission";
     repo = "transmission";
     rev = version;
-    sha256 = "0ccg0km54f700x9p0jsnncnwvfnxfnxf7kcm7pcx1cj0vw78924z";
+    sha256 = "DaaJnnWEZOl6zLVxgg+U8C5ztv7Iq0wJ9yle0Gxwybc=";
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
@@ -73,6 +66,7 @@ in stdenv.mkDerivation {
   nativeBuildInputs = [
     pkg-config
     cmake
+    python3
   ]
   ++ lib.optionals enableGTK3 [ wrapGAppsHook ]
   ++ lib.optionals enableQt [ qt5.wrapQtAppsHook ]
@@ -142,7 +136,7 @@ in stdenv.mkDerivation {
     '';
     homepage = "http://www.transmissionbt.com/";
     license = lib.licenses.gpl2Plus; # parts are under MIT
-    maintainers = with lib.maintainers; [ astsmtl vcunat wizeman ];
+    maintainers = with lib.maintainers; [ astsmtl stephenmw vcunat wizeman ];
     platforms = lib.platforms.unix;
   };
 
