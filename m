From: "Thomas Boerger" <thomas@webhippie.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prowlarr: add a module similar to sonarr/radarr/lidarr
Date: Fri, 01 Apr 2022 18:18:30 +0000
Message-ID: <166851.patch.d0a727229ab9@nixpkgs.nixlore.dev>
In-Reply-To: <166851@nixpkgs.nixlore.dev>
References: <166851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166851/commits/d0a727229ab929457ee8611fbb04e74c88cd07ed
X-GitHub-Login: tboerger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/prowlarr.nix | 42 ++++++++++++++++++++++--
 1 file changed, 39 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/prowlarr.nix b/nixos/modules/services/misc/prowlarr.nix
index ef820b4022d5..1f2e45bedad4 100644
--- a/nixos/modules/services/misc/prowlarr.nix
+++ b/nixos/modules/services/misc/prowlarr.nix
@@ -11,15 +11,37 @@ in
     services.prowlarr = {
       enable = mkEnableOption "Prowlarr";
 
+      dataDir = mkOption {
+        type = types.str;
+        default = "/var/lib/prowlarr";
+        description = "The directory where Prowlarr stores its data files.";
+      };
+
       openFirewall = mkOption {
         type = types.bool;
         default = false;
         description = "Open ports in the firewall for the Prowlarr web interface.";
       };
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
@@ -27,9 +49,9 @@ in
 
       serviceConfig = {
         Type = "simple";
-        DynamicUser = true;
-        StateDirectory = "prowlarr";
-        ExecStart = "${pkgs.prowlarr}/bin/Prowlarr -nobrowser -data=/var/lib/prowlarr";
+        User = cfg.user;
+        Group = cfg.group;
+        ExecStart = "${pkgs.prowlarr}/bin/Prowlarr -nobrowser -data=${cfg.dataDir}";
         Restart = "on-failure";
       };
     };
@@ -37,5 +59,19 @@ in
     networking.firewall = mkIf cfg.openFirewall {
       allowedTCPPorts = [ 9696 ];
     };
+
+    users.users = mkIf (cfg.user == "prowlarr") {
+      prowlarr = {
+        group = cfg.group;
+        home = "/var/lib/prowlarr";
+        uid = config.ids.uids.prowlarr;
+      };
+    };
+
+    users.groups = mkIf (cfg.group == "prowlarr") {
+      prowlarr = {
+        gid = config.ids.gids.prowlarr;
+      };
+    };
   };
 }
