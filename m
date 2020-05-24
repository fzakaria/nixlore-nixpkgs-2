From: "Jordi Masip" <jordi@masip.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/36] Use mkEnableOption in phosh-ui
Date: Sun, 24 May 2020 10:52:11 +0000
Message-ID: <88767.patch.217ff74017db@nixpkgs.nixlore.dev>
In-Reply-To: <88767@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767/commits/217ff74017dbf1d176f899512df83c0d868e2410
X-GitHub-Login: masipcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/phosh-ui.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/programs/phosh-ui.nix b/nixos/modules/programs/phosh-ui.nix
index 0dfb56b583fd..bb4f36c52eb6 100644
--- a/nixos/modules/programs/phosh-ui.nix
+++ b/nixos/modules/programs/phosh-ui.nix
@@ -1,7 +1,7 @@
 { config, lib, pkgs, ... }:
 
 let
-  inherit (lib) mkOption mkIf types;
+  inherit (lib) mkEnableOption mkIf types;
   cfg = config.programs.phosh-ui;
 
   # Based on https://source.puri.sm/Librem5/librem5-base/-/blob/4596c1056dd75ac7f043aede07887990fd46f572/default/sm.puri.OSK0.desktop
@@ -27,13 +27,9 @@ in
 
   options = {
     programs.phosh-ui = {
-      enable = mkOption {
-        default = false;
-        type = types.bool;
-        description = ''
-          Phosh, related packages and default configurations.
-        '';
-      };
+      enable = mkEnableOption ''
+        Whether to enable, Phosh, related packages and default configurations.
+      '';
     };
   };
 
