From: "Emilio Perez" <emilio.perez-juarez@diamond.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] nixos/fontdir: add group of options for fontDir
Date: Sun, 30 Aug 2020 21:05:01 +0000
Message-ID: <96697.patch.c99bd9bedf72@nixpkgs.nixlore.dev>
In-Reply-To: <96697@nixpkgs.nixlore.dev>
References: <96697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96697/commits/c99bd9bedf7291390c28eddb31f8ed2aeec8ea7f
X-GitHub-Login: EmilioPeJu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Renaming enableFontDir to fontDir.enable
---
 nixos/modules/config/fonts/fontdir.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/config/fonts/fontdir.nix b/nixos/modules/config/fonts/fontdir.nix
index 52fd2677d13c..be06991063c6 100644
--- a/nixos/modules/config/fonts/fontdir.nix
+++ b/nixos/modules/config/fonts/fontdir.nix
@@ -20,10 +20,9 @@ in
 {
 
   options = {
+    fonts.fontDir = {
 
-    fonts = {
-
-      enableFontDir = mkOption {
+      enable = mkOption {
         type = types.bool;
         default = false;
         description = ''
@@ -32,11 +31,11 @@ in
         '';
       };
 
-    };
 
+    };
   };
 
-  config = mkIf config.fonts.enableFontDir {
+  config = mkIf config.fonts.fontDir.enable {
 
     # This is enough to make a symlink because the xserver
     # module already links all /share/X11 paths.
@@ -48,4 +47,8 @@ in
 
   };
 
+  imports = [
+    (mkRenamedOptionModule [ "fonts" "enableFontDir" ] [ "fonts" "fontDir" "enable" ])
+  ];
+
 }
