From: "Alex Wied" <centromere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] digibyte: 7.17.2 -> 7.17.3
Date: Thu, 22 Jul 2021 01:28:11 +0000
Message-ID: <131007.patch.3de7ea7f1bb8@nixpkgs.nixlore.dev>
In-Reply-To: <131007@nixpkgs.nixlore.dev>
References: <131007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131007/commits/3de7ea7f1bb860627e9af5491f51163a3b12df9b
X-GitHub-Login: centromere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../blockchains/digibyte/default.nix          | 49 ++++++++-----------
 pkgs/top-level/all-packages.nix               |  1 -
 2 files changed, 21 insertions(+), 29 deletions(-)

diff --git a/pkgs/applications/blockchains/digibyte/default.nix b/pkgs/applications/blockchains/digibyte/default.nix
index acf0b355e640..390360e4eab2 100644
--- a/pkgs/applications/blockchains/digibyte/default.nix
+++ b/pkgs/applications/blockchains/digibyte/default.nix
@@ -1,40 +1,24 @@
-{ lib, stdenv
-, fetchFromGitHub
-, openssl
-, boost
-, libevent
-, autoreconfHook
-, db4
-, pkg-config
-, protobuf
-, hexdump
-, zeromq
-, withGui
-, qtbase ? null
-, qttools ? null
-, wrapQtAppsHook ? null
+{ lib, stdenv, fetchFromGitHub, openssl, boost, libevent, autoreconfHook
+, db4, pkg-config, protobuf, hexdump, zeromq, withGui ? true, qtbase
+, qttools, wrapQtAppsHook
 }:
 
-with lib;
-
 stdenv.mkDerivation rec {
-  pname = "digibyte";
-  version = "7.17.2";
-
-  name = pname + toString (optional (!withGui) "d") + "-" + version;
+  name = "digibyte${lib.optionalString (!withGui) "d"}";
+  version = "7.17.3";
 
   src = fetchFromGitHub {
-    owner = pname;
-    repo = pname;
+    owner = "DigiByte-Core";
+    repo = "digibyte";
     rev = "v${version}";
-    sha256 = "04czj7mx3wpbx4832npk686p9pg5zb6qwlcvnmvqf31hm5qylbxj";
+    sha256 = "0hzsjf70ksbh3f9gp1fpg7b98liymiyf51n6sv0cgnwxd85jgz6c";
   };
 
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
     hexdump
-  ] ++ optionals withGui [
+  ] ++ lib.optionals withGui [
     wrapQtAppsHook
   ];
 
@@ -44,7 +28,7 @@ stdenv.mkDerivation rec {
     libevent
     db4
     zeromq
-  ] ++ optionals withGui [
+  ] ++ lib.optionals withGui [
     qtbase
     qttools
     protobuf
@@ -54,12 +38,21 @@ stdenv.mkDerivation rec {
 
   configureFlags = [
       "--with-boost-libdir=${boost.out}/lib"
-  ] ++ optionals withGui [
+  ] ++ lib.optionals withGui [
       "--with-gui=qt5"
       "--with-qt-bindir=${qtbase.dev}/bin:${qttools.dev}/bin"
   ];
 
-  meta = {
+  postInstall = ''
+    rm $out/bin/test_* $out/bin/bench_*
+  '';
+
+  dontWrapQtApps = withGui;
+  preFixup = lib.optionalString withGui ''
+    wrapQtApp $out/bin/digibyte-qt
+  '';
+
+  meta = with lib; {
     description = "DigiByte (DGB) is a rapidly growing decentralized, global blockchain";
     homepage = "https://digibyte.io/";
     license = licenses.mit;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ff39018a8d66..b5f394823583 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28858,7 +28858,6 @@ with pkgs;
   dero = callPackage ../applications/blockchains/dero { boost = boost165; };
 
   digibyte = libsForQt514.callPackage ../applications/blockchains/digibyte { withGui = true; };
-  digibyted = callPackage ../applications/blockchains/digibyte { withGui = false; };
 
   dogecoin  = callPackage ../applications/blockchains/dogecoin {
     boost = boost165;
