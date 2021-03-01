From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dogecoin: 1.14.2 -> 1.14.3
Date: Mon, 01 Mar 2021 17:58:41 +0000
Message-ID: <114769.patch.2c4a9ef42712@nixpkgs.nixlore.dev>
In-Reply-To: <114769@nixpkgs.nixlore.dev>
References: <114769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114769/commits/2c4a9ef4271253f2274abbac2c94610163d309ea
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/dogecoin.nix | 35 ++++++++++++----------
 pkgs/top-level/all-packages.nix            |  6 +++-
 2 files changed, 24 insertions(+), 17 deletions(-)

diff --git a/pkgs/applications/blockchains/dogecoin.nix b/pkgs/applications/blockchains/dogecoin.nix
index 88439d6bdbfe..69665acb0c05 100644
--- a/pkgs/applications/blockchains/dogecoin.nix
+++ b/pkgs/applications/blockchains/dogecoin.nix
@@ -1,29 +1,32 @@
-{ lib, stdenv , fetchFromGitHub
-, pkg-config, autoreconfHook
-, db5, openssl, boost, zlib, miniupnpc, libevent
-, protobuf, util-linux, qt4, qrencode
-, withGui }:
+{ lib, stdenv, fetchFromGitHub, pkg-config, autoreconfHook, db5
+, openssl, boost, zlib, miniupnpc, libevent, protobuf, qtbase ? null
+, wrapQtAppsHook ? null, qttools ? null, qmake ? null, qrencode, withGui
+, hexdump, Cocoa ? null }:
 
 with lib;
 stdenv.mkDerivation rec {
-  name = "dogecoin" + (toString (optional (!withGui) "d")) + "-" + version;
-  version = "1.14.2";
+  pname = "dogecoin" + (optionalString (!withGui) "d");
+  version = "1.14.3";
 
   src = fetchFromGitHub {
     owner = "dogecoin";
     repo = "dogecoin";
     rev = "v${version}";
-    sha256 = "1gw46q63mjzwvb17ck6p1bap2xpdrap08szw2kjhasa3yvd5swyy";
+    sha256 = "sha256-kozUnIislQDtgjeesYHKu4sB1j9juqaWvyax+Lb/0pc=";
   };
 
-  nativeBuildInputs = [ pkg-config autoreconfHook ];
-  buildInputs = [ openssl db5 openssl util-linux
-                  protobuf boost zlib miniupnpc libevent ]
-                  ++ optionals withGui [ qt4 qrencode ];
+  preConfigure = lib.optionalString withGui ''
+    export LRELEASE=${lib.getDev qttools}/bin/lrelease
+  '';
 
-  configureFlags = [ "--with-incompatible-bdb"
-                     "--with-boost-libdir=${boost.out}/lib" ]
-                     ++ optionals withGui [ "--with-gui" ];
+  nativeBuildInputs = [ pkg-config autoreconfHook hexdump ]
+    ++ optionals withGui [ wrapQtAppsHook qttools ];
+
+  buildInputs = [ openssl db5 openssl protobuf boost zlib miniupnpc libevent ]
+    ++ optionals withGui [ qtbase qrencode Cocoa ];
+
+  configureFlags = [ "--with-incompatible-bdb" "--with-boost-libdir=${boost.out}/lib" ]
+    ++ optionals withGui [ "--with-gui" ];
 
   meta = {
     description = "Wow, such coin, much shiba, very rich";
@@ -36,6 +39,6 @@ stdenv.mkDerivation rec {
     homepage = "http://www.dogecoin.com/";
     license = licenses.mit;
     maintainers = with maintainers; [ edwtjo offline ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fdc4262a4864..b4a6225eb0e3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26503,7 +26503,11 @@ in
   digibyte = libsForQt514.callPackage ../applications/blockchains/digibyte.nix { withGui = true; };
   digibyted = callPackage ../applications/blockchains/digibyte.nix { withGui = false; };
 
-  dogecoin  = callPackage ../applications/blockchains/dogecoin.nix { boost = boost165; withGui = true; };
+  dogecoin  = libsForQt5.callPackage ../applications/blockchains/dogecoin.nix {
+    boost = boost165;
+    withGui = true;
+    inherit (darwin.apple_sdk.frameworks) Cocoa;
+  };
   dogecoind = callPackage ../applications/blockchains/dogecoin.nix { boost = boost165; withGui = false; };
 
   electrs = callPackage ../applications/blockchains/electrs.nix { };
