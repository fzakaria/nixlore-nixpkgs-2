From: "illustris" <rharikrishnan95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] nixos/hbase-standalone: add mkRenamedOptionModule and rename file
Date: Sat, 07 May 2022 12:38:22 +0000
Message-ID: <171949.patch.1dfbd94b7787@nixpkgs.nixlore.dev>
In-Reply-To: <171949@nixpkgs.nixlore.dev>
References: <171949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171949/commits/1dfbd94b7787d82ddbfc688eb3b33b5cca123041
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   2 +-
 .../services/databases/hbase-standalone.nix   | 148 ++++++++++++++++++
 nixos/modules/services/databases/hbase.nix    | 144 -----------------
 3 files changed, 149 insertions(+), 145 deletions(-)
 create mode 100644 nixos/modules/services/databases/hbase-standalone.nix
 delete mode 100644 nixos/modules/services/databases/hbase.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 2ae463190fb5..2c3e40ec465a 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -357,7 +357,7 @@
   ./services/databases/dgraph.nix
   ./services/databases/firebird.nix
   ./services/databases/foundationdb.nix
-  ./services/databases/hbase.nix
+  ./services/databases/hbase-standalone.nix
   ./services/databases/influxdb.nix
   ./services/databases/influxdb2.nix
   ./services/databases/memcached.nix
diff --git a/nixos/modules/services/databases/hbase-standalone.nix b/nixos/modules/services/databases/hbase-standalone.nix
new file mode 100644
index 000000000000..ca891fe8a5cd
--- /dev/null
+++ b/nixos/modules/services/databases/hbase-standalone.nix
@@ -0,0 +1,148 @@
+{ config, options, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.hbase-standalone;
+  opt = options.services.hbase-standalone;
+
+  buildProperty = configAttr:
+    (builtins.concatStringsSep "\n"
+      (lib.mapAttrsToList
+        (name: value: ''
+          <property>
+            <name>${name}</name>
+            <value>${builtins.toString value}</value>
+          </property>
+        '')
+        configAttr));
+
+  configFile = pkgs.writeText "hbase-site.xml"
+    ''<configuration>
+        ${buildProperty (opt.settings.default // cfg.settings)}
+      </configuration>
+    '';
+
+  configDir = pkgs.runCommand "hbase-config-dir" { preferLocalBuild = true; } ''
+    mkdir -p $out
+    cp ${cfg.package}/conf/* $out/
+    rm $out/hbase-site.xml
+    ln -s ${configFile} $out/hbase-site.xml
+  '' ;
+
+in {
+
+  imports = [
+    (mkRenamedOptionModule [ "services" "hbase" ] [ "services" "hbase-standalone" ])
+  ];
+
+  ###### interface
+
+  options = {
+    services.hbase-standalone = {
+
+      enable = mkEnableOption ''
+        HBase master in standalone mode with embedded regionserver and zookeper.
+        Do not use this configuration for production nor for evaluating HBase performance.
+      '';
+
+      package = mkOption {
+        type = types.package;
+        default = pkgs.hbase;
+        defaultText = literalExpression "pkgs.hbase";
+        description = lib.mdDoc ''
+          HBase package to use.
+        '';
+      };
+
+
+      user = mkOption {
+        type = types.str;
+        default = "hbase";
+        description = lib.mdDoc ''
+          User account under which HBase runs.
+        '';
+      };
+
+      group = mkOption {
+        type = types.str;
+        default = "hbase";
+        description = lib.mdDoc ''
+          Group account under which HBase runs.
+        '';
+      };
+
+      dataDir = mkOption {
+        type = types.path;
+        default = "/var/lib/hbase";
+        description = lib.mdDoc ''
+          Specifies location of HBase database files. This location should be
+          writable and readable for the user the HBase service runs as
+          (hbase by default).
+        '';
+      };
+
+      logDir = mkOption {
+        type = types.path;
+        default = "/var/log/hbase";
+        description = lib.mdDoc ''
+          Specifies the location of HBase log files.
+        '';
+      };
+
+      settings = mkOption {
+        type = with lib.types; attrsOf (oneOf [ str int bool ]);
+        default = {
+          "hbase.rootdir" = "file://${cfg.dataDir}/hbase";
+          "hbase.zookeeper.property.dataDir" = "${cfg.dataDir}/zookeeper";
+        };
+        defaultText = literalExpression ''
+          {
+            "hbase.rootdir" = "file://''${config.${opt.dataDir}}/hbase";
+            "hbase.zookeeper.property.dataDir" = "''${config.${opt.dataDir}}/zookeeper";
+          }
+        '';
+        description = lib.mdDoc ''
+          configurations in hbase-site.xml, see <https://github.com/apache/hbase/blob/master/hbase-server/src/test/resources/hbase-site.xml> for details.
+        '';
+      };
+
+    };
+  };
+
+  ###### implementation
+
+  config = mkIf cfg.enable {
+
+    systemd.tmpfiles.rules = [
+      "d '${cfg.dataDir}' - ${cfg.user} ${cfg.group} - -"
+      "d '${cfg.logDir}' - ${cfg.user} ${cfg.group} - -"
+    ];
+
+    systemd.services.hbase = {
+      description = "HBase Server";
+      wantedBy = [ "multi-user.target" ];
+
+      environment = {
+        # JRE 15 removed option `UseConcMarkSweepGC` which is needed.
+        JAVA_HOME = "${pkgs.jre8}";
+        HBASE_LOG_DIR = cfg.logDir;
+      };
+
+      serviceConfig = {
+        User = cfg.user;
+        Group = cfg.group;
+        ExecStart = "${cfg.package}/bin/hbase --config ${configDir} master start";
+      };
+    };
+
+    users.users.hbase = {
+      description = "HBase Server user";
+      group = "hbase";
+      uid = config.ids.uids.hbase;
+    };
+
+    users.groups.hbase.gid = config.ids.gids.hbase;
+
+  };
+}
diff --git a/nixos/modules/services/databases/hbase.nix b/nixos/modules/services/databases/hbase.nix
deleted file mode 100644
index 7c40703282a6..000000000000
--- a/nixos/modules/services/databases/hbase.nix
+++ /dev/null
@@ -1,144 +0,0 @@
-{ config, options, lib, pkgs, ... }:
-
-with lib;
-
-let
-  cfg = config.services.hbase-standalone;
-  opt = options.services.hbase-standalone;
-
-  buildProperty = configAttr:
-    (builtins.concatStringsSep "\n"
-      (lib.mapAttrsToList
-        (name: value: ''
-          <property>
-            <name>${name}</name>
-            <value>${builtins.toString value}</value>
-          </property>
-        '')
-        configAttr));
-
-  configFile = pkgs.writeText "hbase-site.xml"
-    ''<configuration>
-        ${buildProperty (opt.settings.default // cfg.settings)}
-      </configuration>
-    '';
-
-  configDir = pkgs.runCommand "hbase-config-dir" { preferLocalBuild = true; } ''
-    mkdir -p $out
-    cp ${cfg.package}/conf/* $out/
-    rm $out/hbase-site.xml
-    ln -s ${configFile} $out/hbase-site.xml
-  '' ;
-
-in {
-
-  ###### interface
-
-  options = {
-    services.hbase-standalone = {
-
-      enable = mkEnableOption ''
-        HBase master in standalone mode with embedded regionserver and zookeper.
-        Do not use this configuration for production nor for evaluating HBase performance.
-      '';
-
-      package = mkOption {
-        type = types.package;
-        default = pkgs.hbase;
-        defaultText = literalExpression "pkgs.hbase";
-        description = lib.mdDoc ''
-          HBase package to use.
-        '';
-      };
-
-
-      user = mkOption {
-        type = types.str;
-        default = "hbase";
-        description = lib.mdDoc ''
-          User account under which HBase runs.
-        '';
-      };
-
-      group = mkOption {
-        type = types.str;
-        default = "hbase";
-        description = lib.mdDoc ''
-          Group account under which HBase runs.
-        '';
-      };
-
-      dataDir = mkOption {
-        type = types.path;
-        default = "/var/lib/hbase";
-        description = lib.mdDoc ''
-          Specifies location of HBase database files. This location should be
-          writable and readable for the user the HBase service runs as
-          (hbase by default).
-        '';
-      };
-
-      logDir = mkOption {
-        type = types.path;
-        default = "/var/log/hbase";
-        description = lib.mdDoc ''
-          Specifies the location of HBase log files.
-        '';
-      };
-
-      settings = mkOption {
-        type = with lib.types; attrsOf (oneOf [ str int bool ]);
-        default = {
-          "hbase.rootdir" = "file://${cfg.dataDir}/hbase";
-          "hbase.zookeeper.property.dataDir" = "${cfg.dataDir}/zookeeper";
-        };
-        defaultText = literalExpression ''
-          {
-            "hbase.rootdir" = "file://''${config.${opt.dataDir}}/hbase";
-            "hbase.zookeeper.property.dataDir" = "''${config.${opt.dataDir}}/zookeeper";
-          }
-        '';
-        description = lib.mdDoc ''
-          configurations in hbase-site.xml, see <https://github.com/apache/hbase/blob/master/hbase-server/src/test/resources/hbase-site.xml> for details.
-        '';
-      };
-
-    };
-  };
-
-  ###### implementation
-
-  config = mkIf cfg.enable {
-
-    systemd.tmpfiles.rules = [
-      "d '${cfg.dataDir}' - ${cfg.user} ${cfg.group} - -"
-      "d '${cfg.logDir}' - ${cfg.user} ${cfg.group} - -"
-    ];
-
-    systemd.services.hbase = {
-      description = "HBase Server";
-      wantedBy = [ "multi-user.target" ];
-
-      environment = {
-        # JRE 15 removed option `UseConcMarkSweepGC` which is needed.
-        JAVA_HOME = "${pkgs.jre8}";
-        HBASE_LOG_DIR = cfg.logDir;
-      };
-
-      serviceConfig = {
-        User = cfg.user;
-        Group = cfg.group;
-        ExecStart = "${cfg.package}/bin/hbase --config ${configDir} master start";
-      };
-    };
-
-    users.users.hbase = {
-      description = "HBase Server user";
-      group = "hbase";
-      uid = config.ids.uids.hbase;
-    };
-
-    users.groups.hbase.gid = config.ids.gids.hbase;
-
-  };
-}
