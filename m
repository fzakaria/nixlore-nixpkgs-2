From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] namecoin: qt4 -> qt5
Date: Tue, 26 Apr 2022 22:16:14 +0000
Message-ID: <170522.patch.5f9deb1964b7@nixpkgs.nixlore.dev>
In-Reply-To: <170522@nixpkgs.nixlore.dev>
References: <170522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170522/commits/5f9deb1964b7afd4ab83c13b876ac29a094fcc7b
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/namecoin/default.nix | 9 +++++++--
 pkgs/top-level/all-packages.nix                    | 2 +-
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/blockchains/namecoin/default.nix b/pkgs/applications/blockchains/namecoin/default.nix
index d85542db5b6b..8871ccb9f96b 100644
--- a/pkgs/applications/blockchains/namecoin/default.nix
+++ b/pkgs/applications/blockchains/namecoin/default.nix
@@ -1,4 +1,5 @@
-{ lib, stdenv, fetchFromGitHub, openssl, boost, libevent, autoreconfHook, db4, miniupnpc, eject, pkg-config, qt4, protobuf, qrencode, hexdump
+{ lib, stdenv, fetchFromGitHub, openssl, boost, libevent, autoreconfHook, db4, miniupnpc, eject, pkg-config, protobuf, qrencode, hexdump
+, qtbase, qttools, wrapQtAppsHook
 , withGui }:
 
 with lib;
@@ -27,11 +28,15 @@ stdenv.mkDerivation rec {
     miniupnpc
     eject
   ] ++ optionals withGui [
-    qt4
+    wrapQtAppsHook
+    qtbase
+    qttools
     protobuf
     qrencode
   ];
 
+  LRELEASE = "${qttools}/bin/lrelease";
+
   enableParallelBuilding = true;
 
   configureFlags = [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index db85ec622476..15a89013837a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31055,7 +31055,7 @@ with pkgs;
     boost = boost172;
   };
 
-  namecoin  = callPackage ../applications/blockchains/namecoin { withGui = true; };
+  namecoin  = libsForQt5.callPackage ../applications/blockchains/namecoin { withGui = true; };
   namecoind = callPackage ../applications/blockchains/namecoin { withGui = false; };
 
   nbxplorer = callPackage ../applications/blockchains/nbxplorer { };
