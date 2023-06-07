From: "Chris Bailey" <me@cbailey.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prowlarr service: allow setting user and group
Date: Wed, 07 Jun 2023 09:59:34 +0000
Message-ID: <236428.patch.2379a1113e9f@nixpkgs.nixlore.dev>
In-Reply-To: <236428@nixpkgs.nixlore.dev>
References: <236428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236428/commits/2379a1113e9fa30b4b59f7965a32d64594d78dda
X-GitHub-Login: vereis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/prowlarr.nix | 23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/prowlarr.nix b/nixos/modules/services/misc/prowlarr.nix
index 77b8ec989479..cbc3c0ff3ad1 100644
--- a/nixos/modules/services/misc/prowlarr.nix
+++ b/nixos/modules/services/misc/prowlarr.nix
@@ -11,6 +11,18 @@ in
     services.prowlarr = {
       enable = mkEnableOption (lib.mdDoc "Prowlarr");
 
+      user = mkOption {
+        type = types.str;
+        default = "prowlarr";
+        description = lib.mdDoc "User account under which Prowlarr runs.";
+      };
+
+      group = mkOption {
+        type = types.str;
+        default = "prowlarr";
+        description = lib.mdDoc "Group under which Prowlarr runs.";
+      };
+
       openFirewall = mkOption {
         type = types.bool;
         default = false;
@@ -27,13 +39,22 @@ in
 
       serviceConfig = {
         Type = "simple";
-        DynamicUser = true;
+        User = cfg.user;
+        Group = cfg.group;
         StateDirectory = "prowlarr";
         ExecStart = "${pkgs.prowlarr}/bin/Prowlarr -nobrowser -data=/var/lib/prowlarr";
         Restart = "on-failure";
       };
     };
 
+    users.users = mkIf (cfg.user == "prowlarr") {
+      prowlarr = { group = cfg.group; };
+    };
+
+    users.groups = mkIf (cfg.group == "prowlarr") {
+      prowlarr = { };
+    };
+
     networking.firewall = mkIf cfg.openFirewall {
       allowedTCPPorts = [ 9696 ];
     };
