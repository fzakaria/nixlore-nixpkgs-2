From: "Markus Kowalewski" <markus.kowalewski@fysik.su.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/slurm: switch module to RFC42 settings
Date: Fri, 25 Feb 2022 10:45:45 +0000
Message-ID: <161815.patch.9cecb05fd053@nixpkgs.nixlore.dev>
In-Reply-To: <161815@nixpkgs.nixlore.dev>
References: <161815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161815/commits/9cecb05fd0536ced5af250a2ba070063d662ed62
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/computing/slurm/slurm.nix        | 346 ++++++++----------
 nixos/tests/slurm.nix                         |  22 +-
 2 files changed, 165 insertions(+), 203 deletions(-)

diff --git a/nixos/modules/services/computing/slurm/slurm.nix b/nixos/modules/services/computing/slurm/slurm.nix
index 0c80e79d4b79..212e83c75afb 100644
--- a/nixos/modules/services/computing/slurm/slurm.nix
+++ b/nixos/modules/services/computing/slurm/slurm.nix
@@ -3,6 +3,31 @@
 with lib;
 
 let
+  settingsFormat = let
+    listSep = ",";
+    baseTypes = with types; [ bool int float str ];
+    entryType = with types; oneOf ([ (listOf (oneOf baseTypes)) ] ++ baseTypes);
+    settingsType = with types; oneOf [ (attrsOf (attrsOf entryType)) entryType ];
+
+    entryToString = key: val:
+        if isAttrs val then concatStringsSep "\n" (mapAttrsToList (subKey: subVal: "${key}=${subKey} ${valueToString subVal}") val)
+        else "${key}=${valueToString val}";
+
+    valueToString = val:
+        if isList val then concatStringsSep listSep (map (x: valueToString x) val)
+        else if isBool val then (if val then "YES" else "NO")
+        else if isAttrs val then concatStringsSep " " (mapAttrsToList (k: v: "${k}=${valueToString v}") val)
+        else toString val;
+
+    in {
+      type = types.attrsOf settingsType // {
+        description = "Format of slurm config files.";
+      };
+
+      generate = name: value:
+        pkgs.writeTextDir name (( concatStringsSep "\n" (
+          mapAttrsToList (key: val: entryToString key val ) value )) + "\n");
+   };
 
   cfg = config.services.slurm;
   opt = options.services.slurm;
@@ -10,19 +35,7 @@ let
 
   defaultUser = "slurm";
 
-  configFile = pkgs.writeTextDir "slurm.conf"
-    ''
-      ClusterName=${cfg.clusterName}
-      StateSaveLocation=${cfg.stateSaveLocation}
-      SlurmUser=${cfg.user}
-      ${optionalString (cfg.controlMachine != null) "controlMachine=${cfg.controlMachine}"}
-      ${optionalString (cfg.controlAddr != null) "controlAddr=${cfg.controlAddr}"}
-      ${toString (map (x: "NodeName=${x}\n") cfg.nodeName)}
-      ${toString (map (x: "PartitionName=${x}\n") cfg.partitionName)}
-      PlugStackConfig=${plugStackConfig}/plugstack.conf
-      ProctrackType=${cfg.procTrackType}
-      ${cfg.extraConfig}
-    '';
+  configFile = settingsFormat.generate "slurm.conf" cfg.settings;
 
   plugStackConfig = pkgs.writeTextDir "plugstack.conf"
     ''
@@ -30,30 +43,18 @@ let
       ${cfg.extraPlugstackConfig}
     '';
 
-  cgroupConfig = pkgs.writeTextDir "cgroup.conf"
-   ''
-     ${cfg.extraCgroupConfig}
-   '';
+  cgroupConf = settingsFormat.generate "cgroup.conf" cfg.settingsCgroup;
 
-  slurmdbdConf = pkgs.writeText "slurmdbd.conf"
-   ''
-     DbdHost=${cfg.dbdserver.dbdHost}
-     SlurmUser=${cfg.user}
-     StorageType=accounting_storage/mysql
-     StorageUser=${cfg.dbdserver.storageUser}
-     ${cfg.dbdserver.extraConfig}
-   '';
+  slurmdbdConf = settingsFormat.generate "slurmdbd.conf" cfg.dbdserver.settings;
 
   # slurm expects some additional config files to be
   # in the same directory as slurm.conf
   etcSlurm = pkgs.symlinkJoin {
     name = "etc-slurm";
-    paths = [ configFile cgroupConfig plugStackConfig ] ++ cfg.extraConfigPaths;
+    paths = [ configFile cgroupConf plugStackConfig ] ++ cfg.extraConfigPaths;
   };
-in
-
-{
 
+in {
   ###### interface
 
   meta.maintainers = [ maintainers.markuskowa ];
@@ -75,27 +76,45 @@ in
         };
       };
 
-      dbdserver = {
-        enable = mkEnableOption (lib.mdDoc "SlurmDBD service");
+      settings = mkOption {
+        type = settingsFormat.type;
 
-        dbdHost = mkOption {
-          type = types.str;
-          default = config.networking.hostName;
-          defaultText = literalExpression "config.networking.hostName";
-          description = lib.mdDoc ''
-            Hostname of the machine where `slurmdbd`
-            is running (i.e. name returned by `hostname -s`).
-          '';
-        };
+        description = mdDoc ''
+          Contents of `slurm.conf`.
+          An interactive configuration generator can be found [here](http://slurm.schedmd.com/configurator.html).
+        '';
 
-        storageUser = mkOption {
-          type = types.str;
-          default = cfg.user;
-          defaultText = literalExpression "config.${opt.user}";
-          description = lib.mdDoc ''
-            Database user name.
-          '';
-        };
+        example = literalExpression ''
+          settings = {
+            SlurmctldHost = "control";
+            nodeName = {
+              "node[1-2]" = {
+                CPUs = 4;
+                State = "UNKNOWN";
+              };
+              "node[3-4]" = {
+                CPUs = 48;
+                State = "UNKNOWN";
+              };
+            };
+            partitionName = {
+              debug = {
+                Nodes = "node[1-2]";
+                Default = true;
+                MaxTime = "INFINITE";
+                State = "UP";
+              };
+              big = {
+                Nodes = "node[3-4]";
+                State = "UP";
+              };
+            };
+          };
+        '';
+      };
+
+      dbdserver = {
+        enable = mkEnableOption (lib.mdDoc "SlurmDBD service");
 
         storagePassFile = mkOption {
           type = with types; nullOr str;
@@ -106,13 +125,9 @@ in
           '';
         };
 
-        extraConfig = mkOption {
-          type = types.lines;
-          default = "";
-          description = lib.mdDoc ''
-            Extra configuration for `slurmdbd.conf` See also:
-            {manpage}`slurmdbd.conf(8)`.
-          '';
+        settings = mkOption {
+          type = settingsFormat.type;
+          description = mdDoc "Contents of `slurmdbd.conf`. See also {manpage}`slurmdbd.conf(8)`.";
         };
       };
 
@@ -126,7 +141,7 @@ in
         description = lib.mdDoc ''
           Whether to provide a slurm.conf file.
           Enable this option if you do not run a slurm daemon on this host
-          (i.e. `server.enable` and `client.enable` are `false`)
+          (i.e. {option}`server.enable` and {option}`client.enable` are `false`)
           but you still want to run slurm commands from this host.
         '';
       };
@@ -134,63 +149,9 @@ in
       package = mkOption {
         type = types.package;
         default = pkgs.slurm.override { enableX11 = ! cfg.enableSrunX11; };
-        defaultText = literalExpression "pkgs.slurm";
-        example = literalExpression "pkgs.slurm-full";
-        description = lib.mdDoc ''
-          The package to use for slurm binaries.
-        '';
-      };
-
-      controlMachine = mkOption {
-        type = types.nullOr types.str;
-        default = null;
-        example = null;
-        description = lib.mdDoc ''
-          The short hostname of the machine where SLURM control functions are
-          executed (i.e. the name returned by the command "hostname -s", use "tux001"
-          rather than "tux001.my.com").
-        '';
-      };
-
-      controlAddr = mkOption {
-        type = types.nullOr types.str;
-        default = cfg.controlMachine;
-        defaultText = literalExpression "config.${opt.controlMachine}";
-        example = null;
-        description = lib.mdDoc ''
-          Name that ControlMachine should be referred to in establishing a
-          communications path.
-        '';
-      };
-
-      clusterName = mkOption {
-        type = types.str;
-        default = "default";
-        example = "myCluster";
-        description = lib.mdDoc ''
-          Necessary to distinguish accounting records in a multi-cluster environment.
-        '';
-      };
-
-      nodeName = mkOption {
-        type = types.listOf types.str;
-        default = [];
-        example = literalExpression ''[ "linux[1-32] CPUs=1 State=UNKNOWN" ];'';
-        description = lib.mdDoc ''
-          Name that SLURM uses to refer to a node (or base partition for BlueGene
-          systems). Typically this would be the string that "/bin/hostname -s"
-          returns. Note that now you have to write node's parameters after the name.
-        '';
-      };
-
-      partitionName = mkOption {
-        type = types.listOf types.str;
-        default = [];
-        example = literalExpression ''[ "debug Nodes=linux[1-32] Default=YES MaxTime=INFINITE State=UP" ];'';
-        description = lib.mdDoc ''
-          Name by which the partition may be referenced. Note that now you have
-          to write the partition's parameters after the name.
-        '';
+        defaultText = literalMD "pkgs.slurm";
+        example = literalMD "pkgs.slurm";
+        description = mdDoc "The package to use for slurm binaries.";
       };
 
       enableSrunX11 = mkOption {
@@ -211,24 +172,6 @@ in
         '';
       };
 
-      procTrackType = mkOption {
-        type = types.str;
-        default = "proctrack/linuxproc";
-        description = lib.mdDoc ''
-          Plugin to be used for process tracking on a job step basis.
-          The slurmd daemon uses this mechanism to identify all processes
-          which are children of processes it spawns for a user job step.
-        '';
-      };
-
-      stateSaveLocation = mkOption {
-        type = types.str;
-        default = "/var/spool/slurmctld";
-        description = lib.mdDoc ''
-          Directory into which the Slurm controller, slurmctld, saves its state.
-        '';
-      };
-
       user = mkOption {
         type = types.str;
         default = defaultUser;
@@ -240,15 +183,6 @@ in
         '';
       };
 
-      extraConfig = mkOption {
-        default = "";
-        type = types.lines;
-        description = lib.mdDoc ''
-          Extra configuration options that will be added verbatim at
-          the end of the slurm configuration file.
-        '';
-      };
-
       extraPlugstackConfig = mkOption {
         default = "";
         type = types.lines;
@@ -257,13 +191,10 @@ in
         '';
       };
 
-      extraCgroupConfig = mkOption {
-        default = "";
-        type = types.lines;
-        description = lib.mdDoc ''
-          Extra configuration for `cgroup.conf`. This file is
-          used when `procTrackType=proctrack/cgroup`.
-        '';
+      settingsCgroup = mkOption {
+        type = settingsFormat.type;
+        default = {};
+        description = mdDoc "Contents of `cgroup.conf`.";
       };
 
       extraConfigPaths = mkOption {
@@ -280,6 +211,7 @@ in
       etcSlurm = mkOption {
         type = types.path;
         internal = true;
+        readOnly = true;
         default = etcSlurm;
         defaultText = literalMD ''
           Directory created from generated config files and
@@ -308,41 +240,60 @@ in
 
   ###### implementation
 
-  config =
-    let
-      wrappedSlurm = pkgs.stdenv.mkDerivation {
-        name = "wrappedSlurm";
-
-        builder = pkgs.writeText "builder.sh" ''
-          source $stdenv/setup
-          mkdir -p $out/bin
-          find  ${getBin cfg.package}/bin -type f -executable | while read EXE
-          do
-            exename="$(basename $EXE)"
-            wrappername="$out/bin/$exename"
-            cat > "$wrappername" <<EOT
-          #!/bin/sh
-          if [ -z "$SLURM_CONF" ]
-          then
-            SLURM_CONF="${cfg.etcSlurm}/slurm.conf" "$EXE" "\$@"
-          else
-            "$EXE" "\$0"
-          fi
-          EOT
-            chmod +x "$wrappername"
-          done
-
-          mkdir -p $out/share
-          ln -s ${getBin cfg.package}/share/man $out/share/man
-        '';
-      };
+  config = let
+    wrappedSlurm = pkgs.stdenv.mkDerivation {
+      name = "wrappedSlurm";
+
+      builder = pkgs.writeText "builder.sh" ''
+        source $stdenv/setup
+        mkdir -p $out/bin
+        find  ${getBin cfg.package}/bin -type f -executable | while read EXE
+        do
+          exename="$(basename $EXE)"
+          wrappername="$out/bin/$exename"
+          cat > "$wrappername" <<EOT
+        #!/bin/sh
+        if [ -z "$SLURM_CONF" ]
+        then
+          SLURM_CONF="${cfg.etcSlurm}/slurm.conf" "$EXE" "\$@"
+        else
+          "$EXE" "\$0"
+        fi
+        EOT
+          chmod +x "$wrappername"
+        done
+        mkdir -p $out/share
+        ln -s ${getMan cfg.package}/share/man $out/share/man
+      '';
+    };
 
   in mkIf ( cfg.enableStools ||
-            cfg.client.enable ||
-            cfg.server.enable ||
-            cfg.dbdserver.enable ) {
+           cfg.client.enable ||
+           cfg.server.enable ||
+           cfg.dbdserver.enable ) {
+
+    assertions = [ {
+      assertion = ( cfg.enableStools || cfg.client.enable || cfg.server.enable ) ->
+        ( cfg.settings ? ControlMachine || cfg.settings ? SlurmctldHost);
+      message = ''
+        Neither services.slurm.settings.ControlMachine nor services.slurm.settings.SlurmctldHost is set,
+        but Slurm services are requested in the configuation.
+        Please set services.slurm.settings.SlurmctldHost to the hostname running slurmcltd.
+      '';
+    }];
 
-    environment.systemPackages = [ wrappedSlurm ];
+    environment = {
+      systemPackages = [ wrappedSlurm ];
+    };
+
+    services.slurm.settings = {
+      ClusterName = mkDefault "default";
+      StateSaveLocation = mkDefault "/var/spool/slurmctld";
+      SlurmdSpoolDir = mkDefault "/var/spool/slurmd";
+      PlugStackConfig = mkDefault "${plugStackConfig}/plugstack.conf";
+      SlurmUser = mkDefault cfg.user;
+      ProctrackType = mkDefault "proctrack/linuxproc";
+    };
 
     services.munge.enable = mkDefault true;
 
@@ -353,10 +304,10 @@ in
       uid = config.ids.uids.slurm;
     };
 
-    users.groups.slurm.gid = config.ids.uids.slurm;
+    users.groups.slurm.gid = mkIf (cfg.user == defaultUser) config.ids.uids.slurm;
 
-    systemd.services.slurmd = mkIf (cfg.client.enable) {
-      path = with pkgs; [ wrappedSlurm coreutils ]
+    systemd.services.slurmd = mkIf cfg.client.enable {
+      path = with pkgs; [ coreutils ]
         ++ lib.optional cfg.enableSrunX11 slurm-spank-x11;
 
       wantedBy = [ "multi-user.target" ];
@@ -379,14 +330,15 @@ in
       };
     };
 
-    systemd.tmpfiles.rules = mkIf cfg.client.enable [
-      "d /var/spool/slurmd 755 root root -"
-    ];
+    systemd.tmpfiles.rules = optional cfg.client.enable
+      "d ${cfg.settings.SlurmdSpoolDir} 755 root root -"
+       ++ optional cfg.server.enable
+      "d ${cfg.settings.StateSaveLocation} 700 ${cfg.user} root -";
 
     services.openssh.forwardX11 = mkIf cfg.client.enable (mkDefault true);
 
-    systemd.services.slurmctld = mkIf (cfg.server.enable) {
-      path = with pkgs; [ wrappedSlurm munge coreutils ]
+    systemd.services.slurmctld = mkIf cfg.server.enable {
+      path = with pkgs; [ munge coreutils ]
         ++ lib.optional cfg.enableSrunX11 slurm-spank-x11;
 
       wantedBy = [ "multi-user.target" ];
@@ -399,25 +351,29 @@ in
         PIDFile = "/run/slurmctld.pid";
         ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
       };
+    };
 
-      preStart = ''
-        mkdir -p ${cfg.stateSaveLocation}
-        chown -R ${cfg.user}:slurm ${cfg.stateSaveLocation}
-      '';
+    services.slurm.dbdserver.settings = {
+      DbdHost = mkDefault config.networking.hostName;
+      SlurmUser = mkDefault cfg.user;
+      StorageType = mkDefault "accounting_storage/mysql";
+      StorageUser = mkDefault "slurm";
     };
 
     systemd.services.slurmdbd = let
       # slurm strips the last component off the path
       configPath = "$RUNTIME_DIRECTORY/slurmdbd.conf";
-    in mkIf (cfg.dbdserver.enable) {
-      path = with pkgs; [ wrappedSlurm munge coreutils ];
+    in mkIf cfg.dbdserver.enable {
+      path = with pkgs; [ munge coreutils ];
 
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" "munged.service" "mysql.service" ];
       requires = [ "munged.service" "mysql.service" ];
 
       preStart = ''
-        install -m 600 -o ${cfg.user} -T ${slurmdbdConf} ${configPath}
+        install -m 600 -o ${cfg.dbdserver.settings.SlurmUser} \
+          -T ${slurmdbdConf}/slurmdbd.conf ${configPath}
+
         ${optionalString (cfg.dbdserver.storagePassFile != null) ''
           echo "StoragePass=$(cat ${cfg.dbdserver.storagePassFile})" \
             >> ${configPath}
@@ -436,7 +392,5 @@ in
         ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
       };
     };
-
   };
-
 }
diff --git a/nixos/tests/slurm.nix b/nixos/tests/slurm.nix
index a6b02e970b0c..63ee2d982bc9 100644
--- a/nixos/tests/slurm.nix
+++ b/nixos/tests/slurm.nix
@@ -2,13 +2,21 @@ import ./make-test-python.nix ({ lib, pkgs, ... }:
 let
     slurmconfig = {
       services.slurm = {
-        controlMachine = "control";
-        nodeName = [ "node[1-3] CPUs=1 State=UNKNOWN" ];
-        partitionName = [ "debug Nodes=node[1-3] Default=YES MaxTime=INFINITE State=UP" ];
-        extraConfig = ''
-          AccountingStorageHost=dbd
-          AccountingStorageType=accounting_storage/slurmdbd
-        '';
+        settings = {
+          SlurmctldHost = "control";
+          nodeName."node[1-3]" = {
+            CPUs = 1;
+            State = "UNKNOWN";
+          };
+          partitionName.debug = {
+            Nodes = "node[1-3]";
+            Default = true;
+            MaxTime = "INFINITE";
+            State = "UP";
+          };
+          AccountingStorageHost = "dbd";
+          AccountingStorageType = "accounting_storage/slurmdbd";
+        };
       };
       environment.systemPackages = [ mpitest ];
       networking.firewall.enable = false;
