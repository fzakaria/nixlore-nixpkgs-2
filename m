From: "zoedsoupe" <zoey.spessanha@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] fix: pr issues
Date: Fri, 23 Apr 2021 03:00:42 +0000
Message-ID: <120292.patch.a64c0831b3a6@nixpkgs.nixlore.dev>
In-Reply-To: <120292@nixpkgs.nixlore.dev>
References: <120292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120292/commits/a64c0831b3a6405dba3b94f55ecd72de6f0d76c1
X-GitHub-Login: zoedsoupe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/bloomrpc/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/web/bloomrpc/default.nix b/pkgs/development/web/bloomrpc/default.nix
index 25a62a44d8a6..c3805fe2a266 100644
--- a/pkgs/development/web/bloomrpc/default.nix
+++ b/pkgs/development/web/bloomrpc/default.nix
@@ -1,9 +1,8 @@
-{ lib, fetchurl, appimageTools, pkgs }:
+{ lib, fetchurl, appimageTools }:
 
 let
   pname = "bloomrpc";
   version = "1.5.3";
-  name = "${pname}-${version}";
 
   src = fetchurl {
     url = "https://github.com/uw-labs/${pname}/releases/download/${version}/BloomRPC-${version}.AppImage";
@@ -21,7 +20,7 @@ in appimageTools.wrapType2 {
   extraPkgs = pkgs: appimageTools.defaultFhsEnvArgs.multiPkgs pkgs ++ [ pkgs.bash ];
 
   extraInstallCommands = ''
-    ln -s $out/bin/${name} $out/bin/${pname}
+    ln -s $out/bin/${pname}-${version} $out/bin/${pname}
     install -m 444 -D ${appimageContents}/${pname}.desktop $out/share/applications/${pname}.desktop
     install -m 444 -D ${appimageContents}/${pname}.png \
       $out/share/icons/hicolor/512x512/apps/${pname}.png
@@ -30,8 +29,10 @@ in appimageTools.wrapType2 {
   '';
 
   meta = with lib; {
-    longDescription = "Inspired by Postman and GraphQL Playground
-BloomRPC aims to provide the simplest and most efficient developer experience for exploring and querying your GRPC services.";
+    description = "GUI Client for GRPC Services";
+    longDescription = ''
+    Inspired by Postman and GraphQL Playground BloomRPC aims to provide the simplest and most efficient developer experience for exploring and querying your GRPC services.
+    '';
     homepage = "https://github.com/uw-labs/bloomrpc";
     license = licenses.lgpl3Plus;
     maintainers = with maintainers; [ zoedsoupe ];
