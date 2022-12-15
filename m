From: "Michael Auchter" <a@phire.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mopidy: restart on config changes
Date: Thu, 15 Dec 2022 15:46:51 +0000
Message-ID: <206267.patch.aefcb76ac8ed@nixpkgs.nixlore.dev>
In-Reply-To: <206267@nixpkgs.nixlore.dev>
References: <206267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206267/commits/aefcb76ac8edd08a419c46dc6d9fdc282ed57829
X-GitHub-Login: auchter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ensure mopdiy is restarted when the config files are changed.
---
 nixos/modules/services/audio/mopidy.nix | 66 +++++++++++++------------
 1 file changed, 35 insertions(+), 31 deletions(-)

diff --git a/nixos/modules/services/audio/mopidy.nix b/nixos/modules/services/audio/mopidy.nix
index 40e8679f53d7..e98126c4c237 100644
--- a/nixos/modules/services/audio/mopidy.nix
+++ b/nixos/modules/services/audio/mopidy.nix
@@ -68,41 +68,45 @@ in {
 
   ###### implementation
 
-  config = mkIf cfg.enable {
-
-    systemd.tmpfiles.rules = [
-      "d '${cfg.dataDir}' - mopidy mopidy - -"
-    ];
-
-    systemd.services.mopidy = {
-      wantedBy = [ "multi-user.target" ];
-      after = [ "network.target" "sound.target" ];
-      description = "mopidy music player daemon";
-      serviceConfig = {
-        ExecStart = "${mopidyEnv}/bin/mopidy --config ${concatStringsSep ":" ([mopidyConf] ++ cfg.extraConfigFiles)}";
-        User = "mopidy";
+  config = mkIf cfg.enable (
+    let
+      allConfigs = [mopidyConf] ++ cfg.extraConfigFiles;
+    in
+    {
+      systemd.tmpfiles.rules = [
+        "d '${cfg.dataDir}' - mopidy mopidy - -"
+      ];
+
+      systemd.services.mopidy = {
+        wantedBy = [ "multi-user.target" ];
+        after = [ "network.target" "sound.target" ];
+        description = "mopidy music player daemon";
+        restartTriggers = allConfigs;
+        serviceConfig = {
+          ExecStart = "${mopidyEnv}/bin/mopidy --config ${concatStringsSep ":" allConfigs}";
+          User = "mopidy";
+        };
       };
-    };
 
-    systemd.services.mopidy-scan = {
-      description = "mopidy local files scanner";
-      serviceConfig = {
-        ExecStart = "${mopidyEnv}/bin/mopidy --config ${concatStringsSep ":" ([mopidyConf] ++ cfg.extraConfigFiles)} local scan";
-        User = "mopidy";
-        Type = "oneshot";
+      systemd.services.mopidy-scan = {
+        description = "mopidy local files scanner";
+        serviceConfig = {
+          ExecStart = "${mopidyEnv}/bin/mopidy --config ${concatStringsSep ":" allConfigs} local scan";
+          User = "mopidy";
+          Type = "oneshot";
+        };
       };
-    };
-
-    users.users.mopidy = {
-      inherit uid;
-      group = "mopidy";
-      extraGroups = [ "audio" ];
-      description = "Mopidy daemon user";
-      home = cfg.dataDir;
-    };
 
-    users.groups.mopidy.gid = gid;
+      users.users.mopidy = {
+        inherit uid;
+        group = "mopidy";
+        extraGroups = [ "audio" ];
+        description = "Mopidy daemon user";
+        home = cfg.dataDir;
+      };
 
-  };
+      users.groups.mopidy.gid = gid;
 
+    }
+  );
 }
