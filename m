From: "Piper McCorkle" <contact@piperswe.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/cloudflared: remove unnecessary lib.*
Date: Tue, 12 Oct 2021 05:36:49 +0000
Message-ID: <141330.patch.c93cb35be166@nixpkgs.nixlore.dev>
In-Reply-To: <141330@nixpkgs.nixlore.dev>
References: <141330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141330/commits/c93cb35be1663e2d2c3a5993db83d08c788aba6a
X-GitHub-Login: piperswe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/cloudflared.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/cloudflared.nix b/nixos/modules/services/networking/cloudflared.nix
index 2ba2b6140c2a..8fe253b82234 100644
--- a/nixos/modules/services/networking/cloudflared.nix
+++ b/nixos/modules/services/networking/cloudflared.nix
@@ -11,14 +11,14 @@ in
 
   options = {
     services.cloudflared = {
-      enable = lib.mkEnableOption "cloudflared";
-      package = lib.mkOption {
-        type = lib.types.package;
+      enable = mkEnableOption "cloudflared";
+      package = mkOption {
+        type = types.package;
         default = pkgs.cloudflared;
         description = "The cloudflared package to use";
         example = literalExpression ''pkgs.cloudflared'';
       };
-      config = lib.mkOption {
+      config = mkOption {
         type = settingsFormat.type;
         description = "Contents of the config.yaml as an attrset; see https://developers.cloudflare.com/cloudflare-one/connections/connect-apps/configuration/configuration-file for documentation on the contents";
         example = literalExpression ''
@@ -38,7 +38,7 @@ in
     };
   };
 
-  config = lib.mkIf cfg.enable ({
+  config = mkIf cfg.enable ({
     # Prefer the config file over settings if both are set.
     services.cloudflared.configFile = mkDefault (settingsFormat.generate "cloudflared.yaml" cfg.config);
 
