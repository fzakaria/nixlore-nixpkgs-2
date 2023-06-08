From: "Samuel Tam" <heiyiutam@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/minecraft-server: add cfg.serverIcon
Date: Thu, 08 Jun 2023 16:25:44 +0000
Message-ID: <236693.patch.1ddfba97739e@nixpkgs.nixlore.dev>
In-Reply-To: <236693@nixpkgs.nixlore.dev>
References: <236693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236693/commits/1ddfba97739e81935cb61b9689c169a9a246fa1d
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/games/minecraft-server.nix       | 23 +++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/games/minecraft-server.nix b/nixos/modules/services/games/minecraft-server.nix
index 77f92ab97db7..1bcd4adc3b2f 100644
--- a/nixos/modules/services/games/minecraft-server.nix
+++ b/nixos/modules/services/games/minecraft-server.nix
@@ -67,8 +67,9 @@ in {
         description = lib.mdDoc ''
           Whether to use a declarative Minecraft server configuration.
           Only if set to `true`, the options
-          {option}`services.minecraft-server.whitelist` and
-          {option}`services.minecraft-server.serverProperties` will be
+          {option}`services.minecraft-server.whitelist`,
+          {option}`services.minecraft-server.serverProperties` and
+          {option}`services.minecraft-server.serverIcon` will be
           applied.
         '';
       };
@@ -150,6 +151,18 @@ in {
         '';
       };
 
+      serverIcon = mkOption {
+        type = with types; path // {
+          description = "path of a .png file";
+          check = x: path.check x && (strMatching ".*\\.png").check (toString x);
+        };
+        default = null;
+        description = lib.mdDoc ''
+          Server icon that shows up in the Multiplayer list. Must be a 64x64 PNG file.
+          Only has an effect when {option}`services.minecraft-server.declarative` is `true`.
+        '';
+      };
+
       package = mkOption {
         type = types.package;
         default = pkgs.minecraft-server;
@@ -242,12 +255,18 @@ in {
           # Was declarative before, no need to back up anything
           ln -sf ${whitelistFile} whitelist.json
           cp -f ${serverPropertiesFile} server.properties
+      '' + lib.optionalString (cfg.serverIcon != null) ''
+          ln -sf ${cfg.serverIcon} server-icon.png
+      '' + ''
 
         else
 
           # Declarative for the first time, backup stateful files
           ln -sb --suffix=.stateful ${whitelistFile} whitelist.json
           cp -b --suffix=.stateful ${serverPropertiesFile} server.properties
+      '' + lib.optionalString (cfg.serverIcon != null) ''
+          ln -sb --suffix=.stateful ${cfg.serverIcon} server-icon.png
+      '' + ''
 
           # server.properties must have write permissions, because every time
           # the server starts it first parses the file and then regenerates it..
