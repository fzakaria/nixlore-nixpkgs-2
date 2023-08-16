From: "Martim Monis" <35880776+creaaidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add invidious system user and group
Date: Wed, 16 Aug 2023 20:16:37 +0000
Message-ID: <249611.patch.1243edb2430a@nixpkgs.nixlore.dev>
In-Reply-To: <249611@nixpkgs.nixlore.dev>
References: <249611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249611/commits/1243edb2430a327dae86e5bce9fd28cf9c95a9e0
X-GitHub-Login: rosxz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add invidious system user, group and less relevant systemd service group.
The invidious system user and group are relevant for the extra settings file option, as without them one cannot (afaik), for example, use Agenix to create a file with permission invidious:invidious with hmac_key secret within.
---
 nixos/modules/services/web-apps/invidious.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/nixos/modules/services/web-apps/invidious.nix b/nixos/modules/services/web-apps/invidious.nix
index 61c52ee03dc6..069811f859ee 100644
--- a/nixos/modules/services/web-apps/invidious.nix
+++ b/nixos/modules/services/web-apps/invidious.nix
@@ -7,6 +7,19 @@ let
 
   settingsFile = settingsFormat.generate "invidious-settings" cfg.settings;
 
+  hostConfig = {
+    users.users.invidious = {
+        isSystemUser = true;
+        group = "invidious";
+        # uid = config.ids.uids.invidious;
+        description = "Invidious web service user";
+    };
+
+    users.groups.invidious = {
+        # gid = config.ids.gids.invidious;
+    };
+  };
+
   serviceConfig = {
     systemd.services.invidious = {
       description = "Invidious (An alternative YouTube front-end)";
@@ -118,6 +131,7 @@ let
 
       serviceConfig = {
         User = "invidious";
+        Group = "invidious";
       };
     };
   };
@@ -257,6 +271,7 @@ in
   };
 
   config = lib.mkIf cfg.enable (lib.mkMerge [
+    hostConfig
     serviceConfig
     localDatabaseConfig
     nginxConfig
