From: "Jan Solanti" <jhs@psonet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] pipewire: rename pwms to media-session
Date: Sat, 23 Jan 2021 17:57:26 +0000
Message-ID: <110615.patch.3d6968828932@nixpkgs.nixlore.dev>
In-Reply-To: <110615@nixpkgs.nixlore.dev>
References: <110615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110615/commits/3d69688289324d0b7167454fa42b240f543c6c93
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/pipewire/pipewire-media-session.nix       | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/desktops/pipewire/pipewire-media-session.nix b/nixos/modules/services/desktops/pipewire/pipewire-media-session.nix
index 4043d7dcfc43..168cf13a88cb 100644
--- a/nixos/modules/services/desktops/pipewire/pipewire-media-session.nix
+++ b/nixos/modules/services/desktops/pipewire/pipewire-media-session.nix
@@ -4,7 +4,7 @@
 with lib;
 
 let
-  cfg = config.services.pipewire.pwms;
+  cfg = config.services.pipewire.media-session;
   enable32BitAlsaPlugins = cfg.alsa.support32Bit
                            && pkgs.stdenv.isx86_64
                            && pkgs.pkgsi686Linux.pipewire != null;
@@ -34,8 +34,12 @@ in {
 
   ###### interface
   options = {
-    services.pipewire.pwms = {
-      enable = mkEnableOption "Example pipewire session manager";
+    services.pipewire.media-session = {
+      enable = mkOption {
+        type = types.bool;
+        default = true;
+        description = "Example pipewire session manager";
+      };
 
       package = mkOption {
         type = types.package;
