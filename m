From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chrysalis: 0.12.0 -> 0.13.2
Date: Wed, 19 Jul 2023 05:03:27 +0000
Message-ID: <244273.patch.8d6e4ab13267@nixpkgs.nixlore.dev>
In-Reply-To: <244273@nixpkgs.nixlore.dev>
References: <244273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244273/commits/8d6e4ab13267e05bdb1eb1935b5f7065a3dd8fa4
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: éclairevoyant <848000+eclairevoyant@users.noreply.github.com>
---
 pkgs/applications/misc/chrysalis/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/chrysalis/default.nix b/pkgs/applications/misc/chrysalis/default.nix
index d5b35fc04ce4..1491101a023c 100644
--- a/pkgs/applications/misc/chrysalis/default.nix
+++ b/pkgs/applications/misc/chrysalis/default.nix
@@ -2,15 +2,16 @@
 
 let
   pname = "chrysalis";
-  version = "0.12.0";
+  version = "0.13.2";
 in appimageTools.wrapAppImage rec {
+  inherit pname version;
   name = "${pname}-${version}-binary";
 
   src = appimageTools.extract {
     inherit name;
     src = fetchurl {
-      url = "https://github.com/keyboardio/${pname}/releases/download/v${version}/${pname}-${version}.AppImage";
-      sha256 = "sha256-sQoEO1UII4Gbp7UbHCCyejsd94lkBbi93TH325EamFc=";
+      url = "https://github.com/keyboardio/${pname}/releases/download/v${version}/${pname}-${version}-x64.AppImage";
+      hash = "sha256-PW0cvH+8iCCuId3NJTiJjD3QdXm3+mn/TJhofTWATCg=";
     };
   };
 
@@ -36,7 +37,7 @@ in appimageTools.wrapAppImage rec {
     description = "A graphical configurator for Kaleidoscope-powered keyboards";
     homepage = "https://github.com/keyboardio/Chrysalis";
     license = licenses.gpl3;
-    maintainers = with maintainers; [ aw ];
+    maintainers = with maintainers; [ aw eclairevoyant ];
     platforms = [ "x86_64-linux" ];
   };
 }
