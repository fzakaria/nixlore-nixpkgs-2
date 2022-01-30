From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/ups: run as non-root user
Date: Sun, 30 Jan 2022 18:13:32 +0000
Message-ID: <157428.patch.0d6a094c7d13@nixpkgs.nixlore.dev>
In-Reply-To: <157428@nixpkgs.nixlore.dev>
References: <157428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157428/commits/0d6a094c7d13ac502994aa1bd26d872a3eca34c4
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/ups.nix | 50 +++++++++++++++--------
 1 file changed, 34 insertions(+), 16 deletions(-)

diff --git a/nixos/modules/services/monitoring/ups.nix b/nixos/modules/services/monitoring/ups.nix
index ae5097c54424..a4fc387befe8 100644
--- a/nixos/modules/services/monitoring/ups.nix
+++ b/nixos/modules/services/monitoring/ups.nix
@@ -112,6 +112,18 @@ in
         '';
       };
 
+      user = mkOption {
+        type = types.str;
+        default = "nut";
+        description = "User to run the services as";
+      };
+
+      group = mkOption {
+        type = types.str;
+        default = "nut";
+        description = "Group to run the services as";
+      };
+
       # This option is not used yet.
       mode = mkOption {
         default = "standalone";
@@ -183,7 +195,11 @@ in
       description = "Uninterruptible Power Supplies (Monitor)";
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
-      serviceConfig.Type = "forking";
+      serviceConfig = {
+        Type = "forking";
+        User = cfg.user;
+        Group = cfg.group;
+      };
       script = "${pkgs.nut}/sbin/upsmon";
       environment.NUT_CONFPATH = "/etc/nut/";
       environment.NUT_STATEPATH = "/var/lib/nut/";
@@ -193,9 +209,12 @@ in
       description = "Uninterruptible Power Supplies (Daemon)";
       after = [ "network.target" "upsmon.service" ];
       wantedBy = [ "multi-user.target" ];
-      serviceConfig.Type = "forking";
-      # TODO: replace 'root' by another username.
-      script = "${pkgs.nut}/sbin/upsd -u root";
+      serviceConfig = {
+        Type = "forking";
+        User = cfg.user;
+        Group = cfg.group;
+      };
+      script = "${pkgs.nut}/sbin/upsd -u ${cfg.user}";
       environment.NUT_CONFPATH = "/etc/nut/";
       environment.NUT_STATEPATH = "/var/lib/nut/";
     };
@@ -204,11 +223,12 @@ in
       description = "Uninterruptible Power Supplies (Register all UPS)";
       after = [ "upsd.service" ];
       wantedBy = [ "multi-user.target" ];
-      # TODO: replace 'root' by another username.
-      script = "${pkgs.nut}/bin/upsdrvctl -u root start";
+      script = "${pkgs.nut}/bin/upsdrvctl -u ${cfg.user} start";
       serviceConfig = {
         Type = "oneshot";
         RemainAfterExit = true;
+        User = cfg.user;
+        Group = cfg.group;
       };
       environment.NUT_CONFPATH = "/etc/nut/";
       environment.NUT_STATEPATH = "/var/lib/nut/";
@@ -243,21 +263,19 @@ in
       ''
         # Used to store pid files of drivers.
         mkdir -p /var/state/ups
+        chown ${cfg.user}:${cfg.group} -R /var/state/ups
       '';
 
-
-/*
-    users.users.nut =
-      { uid = 84;
-        home = "/var/lib/nut";
+    users = {
+      users."${cfg.user}" = {
+        isSystemUser = true;
+        home = "/var/lib/nut/";
         createHome = true;
         group = "nut";
-        description = "UPnP A/V Media Server user";
+        description = "Network UPS Tools";
       };
-
-    users.groups."nut" =
-      { gid = 84; };
-*/
+      groups."${cfg.group}" = { };
+    };
 
   };
 }
