From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <kpg@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] nixos/fossil-server: add user, group options
Date: Sat, 31 Oct 2020 11:39:01 +0000
Message-ID: <102221.patch.e5e41a3a2a13@nixpkgs.nixlore.dev>
In-Reply-To: <102221@nixpkgs.nixlore.dev>
References: <102221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102221/commits/e5e41a3a2a130d6ce4ad8d38221d5d1980202155
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows to control what the Fossil server sees by setting chowns on fs,
and makes it persist between reboots
---
 .../services/development/fossil-server.nix    | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/nixos/modules/services/development/fossil-server.nix b/nixos/modules/services/development/fossil-server.nix
index e9ea901ff460..2e35cf0a0dc4 100644
--- a/nixos/modules/services/development/fossil-server.nix
+++ b/nixos/modules/services/development/fossil-server.nix
@@ -103,17 +103,40 @@ in
       description = ''If REPOSITORY is dir, URL "/" lists repos.'';
     };
 
+    user = mkOption {
+      type = types.str;
+      default = "fossil";
+      description = "User to run fossil as";
+    };
+
+    group = mkOption {
+      type = types.str;
+      default = "fossil";
+      description = "Group to run fossil as";
+    };
+
   };
 
   ###### implementation
 
   config = mkIf cfg.enable {
 
+    users.users.${cfg.user} = {
+      description     = "Fossil server user";
+      group           = cfg.group;
+    };
+
+    users.groups.${cfg.group} = {
+      members = [ cfg.user ];
+    };
+
     networking.firewall.allowedTCPPorts = [ cfg.port ];
     systemd.services.fossil = {
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
       serviceConfig = {
+        User = cfg.user;
+        Group = cfg.group;
         ExecStart = "${pkgs.fossil}/bin/fossil server "
         + (optionalString (cfg.baseurl != "") "--baseurl ${cfg.baseurl} ")
         + (optionalString (cfg.extroot != "") "--extroot ${cfg.extroot} ")
