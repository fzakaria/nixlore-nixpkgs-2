From: "snicket2100" <57048005+snicket2100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/amuled: User creation fixed
Date: Sun, 16 Apr 2023 16:53:56 +0000
Message-ID: <226502.patch.1dda7003a3f1@nixpkgs.nixlore.dev>
In-Reply-To: <226502@nixpkgs.nixlore.dev>
References: <226502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226502/commits/1dda7003a3f1117b8ecae4679bfc8befd093a4d4
X-GitHub-Login: snicket2100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module didn't work unless `services.amule.user` was manually
specified.
---
 nixos/modules/services/networking/amuled.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/networking/amuled.nix b/nixos/modules/services/networking/amuled.nix
index 1cd543358196..79936bc6a4be 100644
--- a/nixos/modules/services/networking/amuled.nix
+++ b/nixos/modules/services/networking/amuled.nix
@@ -52,17 +52,19 @@ in
 
   config = mkIf cfg.enable {
 
-    users.users = mkIf (cfg.user == null) [
-      { name = "amule";
+    users.users = optionalAttrs (cfg.user == null) {
+      amule = {
         description = "AMule daemon";
         group = "amule";
         uid = config.ids.uids.amule;
-      } ];
+      };
+    };
 
-    users.groups = mkIf (cfg.user == null) [
-      { name = "amule";
+    users.groups = optionalAttrs (cfg.user == null) {
+      amule = {
         gid = config.ids.gids.amule;
-      } ];
+      };
+    };
 
     systemd.services.amuled = {
       description = "AMule daemon";
