From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libtransmission: init at 3.00
Date: Sat, 10 Apr 2021 09:38:15 +0000
Message-ID: <118998.patch.5419636f148b@nixpkgs.nixlore.dev>
In-Reply-To: <118998@nixpkgs.nixlore.dev>
References: <118998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118998/commits/5419636f148badabea1c263de893d77dae0a0524
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libtransmission/default.nix     | 22 +++++++------------
 1 file changed, 8 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/libraries/libtransmission/default.nix b/pkgs/development/libraries/libtransmission/default.nix
index a8b16cbad695..37a6702e4e18 100644
--- a/pkgs/development/libraries/libtransmission/default.nix
+++ b/pkgs/development/libraries/libtransmission/default.nix
@@ -2,7 +2,7 @@
 , lib
 , fetchFromGitHub
 , cmake
-, pkgconfig
+, pkg-config
 , openssl
 , curl
 , libevent
@@ -13,12 +13,9 @@
 , enableSystemd ? stdenv.isLinux
 }:
 
-let
-  version = "3.00";
-
-in stdenv.mkDerivation {
+stdenv.mkDerivation {
   pname = "libtransmission";
-  inherit version;
+  version = "3.00";
 
   src = fetchFromGitHub {
     owner = "transmission";
@@ -40,7 +37,7 @@ in stdenv.mkDerivation {
     ];
 
   nativeBuildInputs = [
-    pkgconfig
+    pkg-config
     cmake
   ];
 
@@ -50,16 +47,14 @@ in stdenv.mkDerivation {
     libevent
     zlib
     pcre
-  ]
-  ++ lib.optionals enableSystemd [ systemd ]
-  ++ lib.optionals stdenv.isLinux [ inotify-tools ]
-  ;
+  ] ++ lib.optionals enableSystemd [ systemd ]
+  ++ lib.optionals stdenv.isLinux [ inotify-tools ];
 
   NIX_LDFLAGS = lib.optionalString stdenv.isDarwin "-framework CoreFoundation";
 
   installFlags = [ "-C" "libtransmission" ];
 
-  meta = {
+  meta = with lib; {
     description = "A fast, easy and free BitTorrent client";
     longDescription = ''
       Transmission is a BitTorrent client which features a simple interface
@@ -73,10 +68,9 @@ in stdenv.mkDerivation {
         * Full encryption, DHT, and PEX support
     '';
     homepage = "http://www.transmissionbt.com/";
-    license = lib.licenses.gpl2; # parts are under MIT
+    license = with licenses; [ gpl2Only mit ];
     platforms = lib.platforms.unix;
     maintainers = with maintainers; [ onny ];
   };
-
 }
 
