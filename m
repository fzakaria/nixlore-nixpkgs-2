From: "Daniel Wilson-Thomas" <daniel@mojotech.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] nixos/dunst: config options are representative of full value types
Date: Sat, 06 Feb 2021 06:14:52 +0000
Message-ID: <112100.patch.df7d8acc8c48@nixpkgs.nixlore.dev>
In-Reply-To: <112100@nixpkgs.nixlore.dev>
References: <112100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112100/commits/df7d8acc8c48dc4f19dc4c4d932e9c9b7d178bfe
X-GitHub-Login: RocketPuppy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dunst config values can be strings, booleans, or integers. These types
allow users to intuitively use those. Note that reference configs may
encode booleans as "yes" or "no". These work just fine as true/false.
---
 nixos/modules/services/x11/dunst.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/x11/dunst.nix b/nixos/modules/services/x11/dunst.nix
index a7417e6d69a7..13aca632c53d 100644
--- a/nixos/modules/services/x11/dunst.nix
+++ b/nixos/modules/services/x11/dunst.nix
@@ -34,7 +34,7 @@ options.services.dunst = {
   };
 
   globalConfig = mkOption {
-    type = with types; attrsOf str;
+    type = with types; attrsOf (oneOf [bool str int]);
     default = {};
     description = ''
       The global configuration section for dunst.
@@ -42,7 +42,7 @@ options.services.dunst = {
   };
 
   shortcutConfig = mkOption {
-    type = with types; attrsOf str;
+    type = with types; attrsOf (oneOf [bool str int]);
     default = {};
     description = ''
       The shortcut configuration for dunst.
@@ -51,21 +51,21 @@ options.services.dunst = {
 
   urgencyConfig = {
     low = mkOption {
-      type = with types; attrsOf str;
+      type = with types; attrsOf (oneOf [bool str int]);
       default = {};
       description = ''
         The low urgency section of the dunst configuration.
       '';
     };
     normal = mkOption {
-      type = with types; attrsOf str;
+      type = with types; attrsOf (oneOf [bool str int]);
       default = {};
       description = ''
         The normal urgency section of the dunst configuration.
       '';
     };
     critical = mkOption {
-      type = with types; attrsOf str;
+      type = with types; attrsOf (oneOf [bool str int]);
       default = {};
       description = ''
         The critical urgency section of the dunst configuration.
@@ -74,7 +74,7 @@ options.services.dunst = {
   };
 
   rules = mkOption {
-    type = with types; attrsOf (attrsOf str);
+    type = with types; attrsOf (oneOf [bool str int]);
     default = {};
     description = ''
        These rules allow the conditional modification of notifications.
