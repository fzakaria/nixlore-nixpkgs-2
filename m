From: "derBobo" <35769017+derBobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] removed package Option
Date: Mon, 01 Aug 2022 08:54:54 +0000
Message-ID: <184516.patch.2945c0c4f0a8@nixpkgs.nixlore.dev>
In-Reply-To: <184516@nixpkgs.nixlore.dev>
References: <184516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184516/commits/2945c0c4f0a84219f2c8b7e946bf7267cfe16564
X-GitHub-Login: derBobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/limesurvey.nix | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/web-apps/limesurvey.nix b/nixos/modules/services/web-apps/limesurvey.nix
index 0bdcfcdb5c1d..b968cb54a25c 100644
--- a/nixos/modules/services/web-apps/limesurvey.nix
+++ b/nixos/modules/services/web-apps/limesurvey.nix
@@ -12,7 +12,7 @@ let
   group = config.services.httpd.group;
   stateDir = "/var/lib/limesurvey";
 
-  pkg = config.services.limesurvey.package;
+  pkg = pkgs.limesurvey;
 
   configType = with types; oneOf [ (attrsOf configType) str int bool ] // {
     description = "limesurvey config type (str, int, bool or attribute set thereof)";
@@ -34,23 +34,16 @@ in
   options.services.limesurvey = {
     enable = mkEnableOption "Limesurvey web application.";
 
-    package = mkOption{
-      type = types.package;
-      default = pkgs.limesurvey;
-      defaultText = literalExpression "pkgs.limesurvey";
-      description = "The Limesurvey Package to Use";
-    };
-
     encryptionKey = mkOption{
       type = types.str;
       default = "E17687FC77CEE247F0E22BB3ECF27FDE8BEC310A892347EC13013ABA11AA7EB5";
-      description = "CHANGE THIS! 32 Byte long key as used to encrypt Values in the database";
+      description = "CHANGE THIS! 32 Byte long key used to encrypt Values in the database";
     };
 
     encryptionNonce = mkOption{
       type = types.str;
       default = "1ACC8555619929DB91310BE848025A427B0F364A884FFA77";
-      description = "CHANGE THIS! 24 Byte long nonce as used to encrypt Values in the database";
+      description = "CHANGE THIS! 24 Byte long nonce used to encrypt Values in the database";
     };
 
     database = {
