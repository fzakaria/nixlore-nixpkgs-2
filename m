From: "Markus Kowalewski" <markus.kowalewski@fysik.su.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/slurm: deprecated options and moved options.
Date: Fri, 25 Feb 2022 10:45:46 +0000
Message-ID: <161815.patch.945fc9c2235d@nixpkgs.nixlore.dev>
In-Reply-To: <161815@nixpkgs.nixlore.dev>
References: <161815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161815/commits/945fc9c2235d35435838496894d69900c714b3bd
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dbdserver.storagePass and .configFile were already removed in NixOS-21.03.
Add moved and removed options.
---
 .../services/computing/slurm/slurm.nix        | 35 +++++++++++++++----
 1 file changed, 28 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/computing/slurm/slurm.nix b/nixos/modules/services/computing/slurm/slurm.nix
index 212e83c75afb..59d12197abf0 100644
--- a/nixos/modules/services/computing/slurm/slurm.nix
+++ b/nixos/modules/services/computing/slurm/slurm.nix
@@ -227,15 +227,36 @@ in {
 
   };
 
-  imports = [
-    (mkRemovedOptionModule [ "services" "slurm" "dbdserver" "storagePass" ] ''
-      This option has been removed so that the database password is not exposed via the nix store.
-      Use services.slurm.dbdserver.storagePassFile to provide the database password.
+  imports = let
+    removeMessage = "This option has been removed. Please have a look at the 23.05 release notes.";
+    in [
+    (mkRemovedOptionModule [ "services" "slurm" "nodeName" ] ''
+      ${removedMessage}
+      The nodes are now defined in services.slurm.settings.
     '')
-    (mkRemovedOptionModule [ "services" "slurm" "dbdserver" "configFile" ] ''
-      This option has been removed. Use services.slurm.dbdserver.storagePassFile
-      and services.slurm.dbdserver.extraConfig instead.
+    (mkRemovedOptionModule [ "services" "slurm" "partitionName" ] ''
+      ${removedMessage}
+      The partitions are now defined in services.slurm.settings.
     '')
+    (mkRemovedOptionModule [ "services" "slurm" "extraConfig" ] ''
+      ${removedMessage}
+      The configuration for slurm.conf is now defined in services.slurm.settings.
+    '')
+    (mkRemovedOptionModule [ "services" "slurm" "extraCgroupConfig" ] ''
+      ${removedMessage}
+      The configuration for cgroup.conf is now defined in services.slurm.settingsCgroup.
+    '')
+    (mkRemovedOptionModule [ "services" "slurm" "dbdserver" "extraConfig" ] ''
+      ${removedMessage}
+      The configuration for dbdserver.conf is now defined in services.slurm.dbdserver.settings.
+    '')
+    (mkRemovedOptionModule [ "services" "slurm" "controlAddr" ] ''
+     This option is deprecated. See slurm.conf manual.
+    '')
+    (mkRenamedOptionModule [ "services" "slurm" "stateSaveLocation" ] [ "services" "slurm" "settings" "StateSaveLocation" ] )
+    (mkRenamedOptionModule [ "services" "slurm" "procTrackType" ] [ "services" "slurm" "settings" "ProcTrackType" ] )
+    (mkRenamedOptionModule [ "services" "slurm" "controlMachine" ] [ "services" "slurm" "settings" "SlurmctldHost" ] )
+    (mkRenamedOptionModule [ "services" "slurm" "clusterName" ] [ "services" "slurm" "settings" "ClusterName" ] )
   ];
 
   ###### implementation
