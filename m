From: "zoedsoupe" <zoey.spessanha@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] fix: bloomrpc drv
Date: Fri, 23 Apr 2021 03:00:40 +0000
Message-ID: <120292.patch.842ffd1cb66a@nixpkgs.nixlore.dev>
In-Reply-To: <120292@nixpkgs.nixlore.dev>
References: <120292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120292/commits/842ffd1cb66a573e01d81633d8080c0125b363c3
X-GitHub-Login: zoedsoupe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/bloomrpc/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/web/bloomrpc/default.nix b/pkgs/development/web/bloomrpc/default.nix
index 6675e86b66c3..25a62a44d8a6 100644
--- a/pkgs/development/web/bloomrpc/default.nix
+++ b/pkgs/development/web/bloomrpc/default.nix
@@ -3,6 +3,7 @@
 let
   pname = "bloomrpc";
   version = "1.5.3";
+  name = "${pname}-${version}";
 
   src = fetchurl {
     url = "https://github.com/uw-labs/${pname}/releases/download/${version}/BloomRPC-${version}.AppImage";
@@ -11,10 +12,10 @@ let
   };
 
   appimageContents = appimageTools.extractType2 {
-    inherit name src;
+    inherit pname src version;
   };
 in appimageTools.wrapType2 {
-  inherit name src;
+  inherit pname src version;
 
   multiPkgs = null; # no 32bit needed
   extraPkgs = pkgs: appimageTools.defaultFhsEnvArgs.multiPkgs pkgs ++ [ pkgs.bash ];
@@ -33,7 +34,7 @@ in appimageTools.wrapType2 {
 BloomRPC aims to provide the simplest and most efficient developer experience for exploring and querying your GRPC services.";
     homepage = "https://github.com/uw-labs/bloomrpc";
     license = licenses.lgpl3Plus;
-    maintainers = with maintainers; [ matdsoupe ];
+    maintainers = with maintainers; [ zoedsoupe ];
     platforms = [ "x86_64-linux" ];
   };
 }
