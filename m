From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/xdg/autostart: add xdg.autostart.packages
Date: Thu, 31 Aug 2023 07:29:51 +0000
Message-ID: <252508.patch.8342fde2b704@nixpkgs.nixlore.dev>
In-Reply-To: <252508@nixpkgs.nixlore.dev>
References: <252508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252508/commits/8342fde2b704fbdd1a84557f795939165656df66
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/xdg/autostart.nix | 29 +++++++++++++++++++++++---
 1 file changed, 26 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/config/xdg/autostart.nix b/nixos/modules/config/xdg/autostart.nix
index 6f33f592cf572..aceaaa9129a96 100644
--- a/nixos/modules/config/xdg/autostart.nix
+++ b/nixos/modules/config/xdg/autostart.nix
@@ -1,4 +1,13 @@
-{ config, lib, ... }:
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.xdg.autostart;
+in
 {
   meta = {
     maintainers = lib.teams.freedesktop.members;
@@ -13,12 +22,26 @@
         [XDG Autostart specification](https://specifications.freedesktop.org/autostart-spec/autostart-spec-latest.html).
       '';
     };
+    xdg.autostart.packages = lib.mkOption {
+      type = with lib.types; listOf package;
+      default = [ ];
+      description = ''
+        Autostart applications.
+
+        All .desktop files in share/applications are added.
+      '';
+    };
   };
 
-  config = lib.mkIf config.xdg.autostart.enable {
+  config = lib.mkIf cfg.enable {
     environment.pathsToLink = [
       "/etc/xdg/autostart"
     ];
+    environment.etc = lib.mkIf (cfg.packages != [ ]) {
+      "xdg/autostart".source = pkgs.symlinkJoin {
+        name = "autostart";
+        paths = map (p: "${p}/share/applications") cfg.packages;
+      };
+    };
   };
-
 }
