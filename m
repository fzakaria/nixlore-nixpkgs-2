From: "jx11r" <jx11r@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/qtile: add more options to qtile
Date: Sun, 20 Feb 2022 03:35:08 +0000
Message-ID: <160999.patch.b9143ea6ede2@nixpkgs.nixlore.dev>
In-Reply-To: <160999@nixpkgs.nixlore.dev>
References: <160999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160999/commits/b9143ea6ede25739aa499349650c1813d29e6400
X-GitHub-Login: jx11r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/window-managers/qtile.nix    | 31 ++++++++++++++++---
 1 file changed, 27 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/x11/window-managers/qtile.nix b/nixos/modules/services/x11/window-managers/qtile.nix
index 835b41d4ada9..5c0f723d4d7b 100644
--- a/nixos/modules/services/x11/window-managers/qtile.nix
+++ b/nixos/modules/services/x11/window-managers/qtile.nix
@@ -1,25 +1,48 @@
-{ config, lib, pkgs, ... }:
+{ config, pkgs, lib, ... }:
 
 with lib;
 
 let
   cfg = config.services.xserver.windowManager.qtile;
+  qtile = cfg.package;
 in
 
 {
   options = {
-    services.xserver.windowManager.qtile.enable = mkEnableOption "qtile";
+    services.xserver.windowManager.qtile = {
+      enable = mkEnableOption "qtile";
+
+      package = mkOption {
+        type = types.package;
+        default = pkgs.qtile;
+        defaultText = literalExpression "pkgs.qtile";
+        example = literalExpression "pkgs.unstable.qtile";
+        description = "Qtile package to use.";
+      };
+
+      configFile = mkOption {
+        type = with types; nullOr path;
+        default = null;
+        example = literalExpression "/path/to/your/config.py";
+        description = ''
+          Path to the qtile configuration file.
+          If null, $HOME/.config/qtile.config.py will be used.
+        '';
+      };
+    };
   };
 
   config = mkIf cfg.enable {
     services.xserver.windowManager.session = [{
       name = "qtile";
       start = ''
-        ${pkgs.qtile}/bin/qtile start &
+        ${qtile}/bin/qtile start ${optionalString (cfg.configFile != null)
+          "--config \"${cfg.configFile}\""
+        } &
         waitPID=$!
       '';
     }];
 
-    environment.systemPackages = [ pkgs.qtile ];
+    environment.systemPackages = [ qtile ];
   };
 }
