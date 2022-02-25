From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/slurm: keep services.slurm.extraConfig for backwards compatability
Date: Fri, 25 Feb 2022 10:45:48 +0000
Message-ID: <161815.patch.769a76d6ba51@nixpkgs.nixlore.dev>
In-Reply-To: <161815@nixpkgs.nixlore.dev>
References: <161815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161815/commits/769a76d6ba5199e78df61f287cd4450aae68cb9d
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/computing/slurm/slurm.nix        | 29 +++++++++++++------
 1 file changed, 20 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/computing/slurm/slurm.nix b/nixos/modules/services/computing/slurm/slurm.nix
index 59d12197abf0..4c94eeea2c71 100644
--- a/nixos/modules/services/computing/slurm/slurm.nix
+++ b/nixos/modules/services/computing/slurm/slurm.nix
@@ -24,9 +24,10 @@ let
         description = "Format of slurm config files.";
       };
 
-      generate = name: value:
+      generate = name: value: extraText:
         pkgs.writeTextDir name (( concatStringsSep "\n" (
-          mapAttrsToList (key: val: entryToString key val ) value )) + "\n");
+          mapAttrsToList (key: val: entryToString key val ) value )) + "\n"
+            + (optionalString (extraText != null) extraText));
    };
 
   cfg = config.services.slurm;
@@ -35,7 +36,7 @@ let
 
   defaultUser = "slurm";
 
-  configFile = settingsFormat.generate "slurm.conf" cfg.settings;
+  configFile = settingsFormat.generate "slurm.conf" cfg.settings cfg.extraConfig;
 
   plugStackConfig = pkgs.writeTextDir "plugstack.conf"
     ''
@@ -43,9 +44,9 @@ let
       ${cfg.extraPlugstackConfig}
     '';
 
-  cgroupConf = settingsFormat.generate "cgroup.conf" cfg.settingsCgroup;
+  cgroupConf = settingsFormat.generate "cgroup.conf" cfg.settingsCgroup null;
 
-  slurmdbdConf = settingsFormat.generate "slurmdbd.conf" cfg.dbdserver.settings;
+  slurmdbdConf = settingsFormat.generate "slurmdbd.conf" cfg.dbdserver.settings null;
 
   # slurm expects some additional config files to be
   # in the same directory as slurm.conf
@@ -113,6 +114,15 @@ in {
         '';
       };
 
+      extraConfig = mkOption {
+        default = null;
+        type = with types; nullOr lines;
+        description = lib.mdDoc ''
+          Extra configuration options that will be added verbatim at
+          the end of the slurm configuration file.
+        '';
+      };
+
       dbdserver = {
         enable = mkEnableOption (lib.mdDoc "SlurmDBD service");
 
@@ -238,10 +248,6 @@ in {
       ${removedMessage}
       The partitions are now defined in services.slurm.settings.
     '')
-    (mkRemovedOptionModule [ "services" "slurm" "extraConfig" ] ''
-      ${removedMessage}
-      The configuration for slurm.conf is now defined in services.slurm.settings.
-    '')
     (mkRemovedOptionModule [ "services" "slurm" "extraCgroupConfig" ] ''
       ${removedMessage}
       The configuration for cgroup.conf is now defined in services.slurm.settingsCgroup.
@@ -303,6 +309,11 @@ in {
       '';
     }];
 
+    warnings = optional (cfg.extraConfig != null) ''
+      services.slurm.extraConfig is deprecated and will be removed in NixOS 23.11.
+      Please have a look at the 23.05 release notes.
+    '' ;
+
     environment = {
       systemPackages = [ wrappedSlurm ];
     };
