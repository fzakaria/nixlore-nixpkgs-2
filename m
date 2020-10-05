From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] monero: export patched sources
Date: Mon, 05 Oct 2020 21:30:54 +0000
Message-ID: <99662.patch.59fe3e87c32e@nixpkgs.nixlore.dev>
In-Reply-To: <99662@nixpkgs.nixlore.dev>
References: <99662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99662/commits/59fe3e87c32e13f02e84924c3153e0bbd61a6fc6
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed to build monero-gui without duplicating code.
---
 pkgs/applications/blockchains/monero/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/blockchains/monero/default.nix b/pkgs/applications/blockchains/monero/default.nix
index f424624cc298..5b666e92ae8a 100644
--- a/pkgs/applications/blockchains/monero/default.nix
+++ b/pkgs/applications/blockchains/monero/default.nix
@@ -5,9 +5,9 @@
 , randomx, rapidjson
 , CoreData, IOKit, PCSC
 , trezorSupport ? true
-  , libusb1  ? null
-  , protobuf ? null
-  , python3  ? null
+,   libusb1  ? null
+,   protobuf ? null
+,   python3  ? null
 }:
 
 with stdenv.lib;
@@ -32,6 +32,8 @@ stdenv.mkDerivation rec {
   postPatch = ''
     # remove vendored libraries
     rm -r external/{miniupnp,randomx,rapidjson,unbound}
+    # export patched source for monero-gui
+    cp -r . $source
   '';
 
   nativeBuildInputs = [ cmake pkgconfig ];
@@ -52,6 +54,8 @@ stdenv.mkDerivation rec {
     "-DRandomX_ROOT_DIR=${randomx}"
   ] ++ optional stdenv.isDarwin "-DBoost_USE_MULTITHREADED=OFF";
 
+  outputs = [ "out" "source" ];
+
   meta = with stdenv.lib; {
     description = "Private, secure, untraceable currency";
     homepage    = "https://getmonero.org/";
