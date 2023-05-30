From: =?utf-8?q?Tim_H=C3=A4ring?= <tim.haering@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] transmission: 3.00 -> 4.0.3
Date: Tue, 30 May 2023 16:32:24 +0000
Message-ID: <235025.patch.37c43d490466@nixpkgs.nixlore.dev>
In-Reply-To: <235025@nixpkgs.nixlore.dev>
References: <235025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235025/commits/37c43d490466a211d9bd39f4e06e0a7ee7a105e6
X-GitHub-Login: timhae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/p2p/transmission/default.nix     | 17 ++++++-----------
 1 file changed, 6 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/networking/p2p/transmission/default.nix b/pkgs/applications/networking/p2p/transmission/default.nix
index 403b0bc9e87c..c365c2424558 100644
--- a/pkgs/applications/networking/p2p/transmission/default.nix
+++ b/pkgs/applications/networking/p2p/transmission/default.nix
@@ -17,9 +17,11 @@
 , dht
 , libnatpmp
 , libiconv
+, python3
   # Build options
 , enableGTK3 ? false
 , gtk3
+, gtkmm3
 , xorg
 , wrapGAppsHook
 , enableQt ? false
@@ -33,7 +35,7 @@
 }:
 
 let
-  version = "3.00";
+  version = "4.0.3";
 
 in stdenv.mkDerivation {
   pname = "transmission";
@@ -43,18 +45,10 @@ in stdenv.mkDerivation {
     owner = "transmission";
     repo = "transmission";
     rev = version;
-    sha256 = "0ccg0km54f700x9p0jsnncnwvfnxfnxf7kcm7pcx1cj0vw78924z";
+    sha256 = "sha256-P7omd49xLmReo9Zrg0liO1msUVzCa5CxH7PGmH4oPzg=";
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
@@ -89,9 +83,10 @@ in stdenv.mkDerivation {
     miniupnpc
     dht
     libnatpmp
+    python3
   ]
   ++ lib.optionals enableQt [ qt5.qttools qt5.qtbase ]
-  ++ lib.optionals enableGTK3 [ gtk3 xorg.libpthreadstubs ]
+  ++ lib.optionals enableGTK3 [ gtk3 xorg.libpthreadstubs gtkmm3 ]
   ++ lib.optionals enableSystemd [ systemd ]
   ++ lib.optionals stdenv.isLinux [ inotify-tools ]
   ++ lib.optionals stdenv.isDarwin [ libiconv ];
