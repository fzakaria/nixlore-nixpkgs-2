From: "Calum MacRae" <hi@cmacr.ae>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prowlarr: add user/group & dataDir options
Date: Mon, 09 May 2022 21:00:17 +0000
Message-ID: <172246.patch.62c28a1a8d0c@nixpkgs.nixlore.dev>
In-Reply-To: <172246@nixpkgs.nixlore.dev>
References: <172246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172246/commits/62c28a1a8d0c122b8e3986f9acd15a737f4f2919
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In alignment with similar services, these changes provide users with the option
to set the user, group, and data directory for the service process.

Signed-off-by: Calum MacRae <hi@cmacr.ae>
---
 nixos/modules/services/misc/prowlarr.nix | 37 +++++++++++++++++++++++-
 nixos/tests/prowlarr.nix                 |  2 +-
 2 files changed, 37 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/prowlarr.nix b/nixos/modules/services/misc/prowlarr.nix
index 77b8ec989479..fec322bc41ba 100644
--- a/nixos/modules/services/misc/prowlarr.nix
+++ b/nixos/modules/services/misc/prowlarr.nix
@@ -16,10 +16,32 @@ in
         default = false;
         description = lib.mdDoc "Open ports in the firewall for the Prowlarr web interface.";
       };
+
+      dataDir = mkOption {
+        type = types.str;
+        default = "/var/lib/prowlarr";
+        description = "The directory where Prowlarr stores its data files.";
+      };
+
+      user = mkOption {
+        type = types.str;
+        default = "prowlarr";
+        description = "User account under which Prowlarr runs.";
+      };
+
+      group = mkOption {
+        type = types.str;
+        default = "prowlarr";
+        description = "Group under which Prowlarr runs.";
+      };
     };
   };
 
   config = mkIf cfg.enable {
+    systemd.tmpfiles.rules = [
+      "d '${cfg.dataDir}' 0700 ${cfg.user} ${cfg.group} - -"
+    ];
+
     systemd.services.prowlarr = {
       description = "Prowlarr";
       after = [ "network.target" ];
@@ -27,7 +49,8 @@ in
 
       serviceConfig = {
         Type = "simple";
-        DynamicUser = true;
+        User = cfg.user;
+        Group = cfg.group;
         StateDirectory = "prowlarr";
         ExecStart = "${pkgs.prowlarr}/bin/Prowlarr -nobrowser -data=/var/lib/prowlarr";
         Restart = "on-failure";
@@ -37,5 +60,17 @@ in
     networking.firewall = mkIf cfg.openFirewall {
       allowedTCPPorts = [ 9696 ];
     };
+
+    users.users = mkIf (cfg.user == "prowlarr") {
+      prowlarr = {
+        group = cfg.group;
+        home = cfg.dataDir;
+        uid = config.ids.uids.prowlarr;
+      };
+    };
+
+    users.groups = mkIf (cfg.group == "prowlarr") {
+      prowlarr.gid = config.ids.gids.prowlarr;
+    };
   };
 }
diff --git a/nixos/tests/prowlarr.nix b/nixos/tests/prowlarr.nix
index 144cbd5fc95d..a364ddd33e74 100644
--- a/nixos/tests/prowlarr.nix
+++ b/nixos/tests/prowlarr.nix
@@ -4,7 +4,7 @@ with lib;
 
 {
   name = "prowlarr";
-  meta.maintainers = with maintainers; [ jdreaver ];
+  meta.maintainers = with maintainers; [ cmacrae jdreaver ];
 
   nodes.machine =
     { pkgs, ... }:
