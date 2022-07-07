From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] libwebsockets: 4.3.1 -> 4.3.2
Date: Thu, 07 Jul 2022 05:22:01 +0000
Message-ID: <180424.patch.d819f155032a@nixpkgs.nixlore.dev>
In-Reply-To: <180424@nixpkgs.nixlore.dev>
References: <180424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180424/commits/d819f155032abaa4752122d184d21ed1beec09de
X-GitHub-Login: IceCodeNew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drop the upstreamed patch that was required for fixing ttyd.
Changes: https://github.com/warmcat/libwebsockets/compare/v4.3.1...v4.3.2
---
 .../libraries/libwebsockets/default.nix         | 17 ++++-------------
 1 file changed, 4 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/libraries/libwebsockets/default.nix b/pkgs/development/libraries/libwebsockets/default.nix
index 82f5614458f0..9c68c4a86de6 100644
--- a/pkgs/development/libraries/libwebsockets/default.nix
+++ b/pkgs/development/libraries/libwebsockets/default.nix
@@ -5,13 +5,12 @@
 , openssl
 , zlib
 , libuv
-, fetchpatch
 # External poll is required for e.g. mosquitto, but discouraged by the maintainer.
 , withExternalPoll ? false
 }:
 
 let
-  generic = { version, sha256, patches ? [] }: stdenv.mkDerivation rec {
+  generic = { version, hash, patches ? [] }: stdenv.mkDerivation rec {
     pname = "libwebsockets";
     inherit version;
 
@@ -19,7 +18,7 @@ let
       owner = "warmcat";
       repo = "libwebsockets";
       rev = "v${version}";
-      inherit sha256;
+      inherit hash;
     };
 
     inherit patches;
@@ -63,15 +62,7 @@ let
 
 in {
   libwebsockets_4_3 = generic {
-    version = "4.3.1";
-    sha256 = "sha256-lB3JHh058cQc5rycLnHk3JAOgtku0nRCixN5U6lPKq8=";
-    patches = [
-      # fixes the propagated cmake files, fixing the build of ttyd
-      # see also https://github.com/tsl0922/ttyd/issues/918
-      (fetchpatch {
-        url = "https://github.com/warmcat/libwebsockets/commit/99a8b9c4422bed45c8b7412a1e121056f2a6132a.patch";
-        hash = "sha256-zHBo2ZEayvibM+jzeVaZqySxghaOLUglpSFwuGhl6HM=";
-      })
-    ];
+    version = "4.3.2";
+    hash = "sha256-why8LAcc4XN0JdTJ1JoNWijKENL5mOHBsi9K4wpYr2c=";
   };
 }
