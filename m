From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/nfs: clean-up and RFC42 compliance
Date: Tue, 14 Jun 2022 04:31:46 +0000
Message-ID: <177601.patch.9dc6d3f386d9@nixpkgs.nixlore.dev>
In-Reply-To: <177601@nixpkgs.nixlore.dev>
References: <177601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177601/commits/9dc6d3f386d93c0bdfac67eaf1cffba91701bce7
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- RFC42 compliance to avoid having to deal with a wall of text and
  support setting all settings in /etc/nfs.conf
- migrate from preScript to tmpfiles for directory creation and
  settings permissions
- avoid running daemons in double-fork mode if possible

There are no functionality changes or changes to permissions/users as
that will come later.
---
 .../manual/release-notes/rl-2211.section.md   |   2 +
 .../services/network-filesystems/nfsd.nix     | 249 +++++++++---------
 nixos/modules/tasks/filesystems/nfs.nix       | 177 +++++++------
 3 files changed, 214 insertions(+), 214 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
index 1a14885ed8c3..45214d1105c5 100644
--- a/nixos/doc/manual/release-notes/rl-2211.section.md
+++ b/nixos/doc/manual/release-notes/rl-2211.section.md
@@ -47,6 +47,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - The `isPowerPC` predicate, found on `platform` attrsets (`hostPlatform`, `buildPlatform`, `targetPlatform`, etc) has been removed in order to reduce confusion.  The predicate was was defined such that it matches only the 32-bit big-endian members of the POWER/PowerPC family, despite having a name which would imply a broader set of systems.  If you were using this predicate, you can replace `foo.isPowerPC` with `(with foo; isPower && is32bit && isBigEndian)`.
 
+- `services.nfs` has been migrated to follow the RFC42 way of handling options through `services.nfs.settings`.
+
 - PHP 7.4 is no longer supported due to upstream not supporting this
   version for the entire lifecycle of the 22.11 release.
 
diff --git a/nixos/modules/services/network-filesystems/nfsd.nix b/nixos/modules/services/network-filesystems/nfsd.nix
index 1b62bfa82035..90b9cde46fa4 100644
--- a/nixos/modules/services/network-filesystems/nfsd.nix
+++ b/nixos/modules/services/network-filesystems/nfsd.nix
@@ -1,113 +1,106 @@
 { config, lib, pkgs, ... }:
 
-with lib;
-
 let
+  inherit (lib)
+    optionalAttrs optionalString recursiveUpdate
+    mkEnableOption mkOption mkIf types mkRenamedOptionModule mkRemovedOptionModule;
 
   cfg = config.services.nfs.server;
 
   exports = pkgs.writeText "exports" cfg.exports;
 
+  format = pkgs.formats.ini { };
+
+  libDir = "/var/lib/nfs";
+
 in
 
 {
   imports = [
+    (mkRemovedOptionModule [ "services" "nfs" "server" "extraNfsdConfig" ] "RFC42 compliant settings in services.nfs.server.settings")
     (mkRenamedOptionModule [ "services" "nfs" "lockdPort" ] [ "services" "nfs" "server" "lockdPort" ])
     (mkRenamedOptionModule [ "services" "nfs" "statdPort" ] [ "services" "nfs" "server" "statdPort" ])
   ];
 
   ###### interface
 
-  options = {
-
-    services.nfs = {
-
-      server = {
-        enable = mkOption {
-          type = types.bool;
-          default = false;
-          description = ''
-            Whether to enable the kernel's NFS server.
-          '';
-        };
-
-        extraNfsdConfig = mkOption {
-          type = types.str;
-          default = "";
-          description = ''
-            Extra configuration options for the [nfsd] section of /etc/nfs.conf.
-          '';
-        };
+  options.services.nfs.server = {
+    enable = mkEnableOption "the kernel's NFS server";
 
-        exports = mkOption {
-          type = types.lines;
-          default = "";
-          description = ''
-            Contents of the /etc/exports file.  See
-            <citerefentry><refentrytitle>exports</refentrytitle>
-            <manvolnum>5</manvolnum></citerefentry> for the format.
-          '';
-        };
+    settings = mkOption {
+      type = format.type;
+      default = { };
+      description = ''
+        Extra configuration options for /etc/nfs.conf.
 
-        hostName = mkOption {
-          type = types.nullOr types.str;
-          default = null;
-          description = ''
-            Hostname or address on which NFS requests will be accepted.
-            Default is all.  See the <option>-H</option> option in
-            <citerefentry><refentrytitle>nfsd</refentrytitle>
-            <manvolnum>8</manvolnum></citerefentry>.
-          '';
-        };
-
-        nproc = mkOption {
-          type = types.int;
-          default = 8;
-          description = ''
-            Number of NFS server threads.  Defaults to the recommended value of 8.
-          '';
-        };
+        See <citerefentry><refentrytitle>nfs.conf</refentrytitle><manvolnum>5</manvolnum></citerefentry>
+      '';
+    };
 
-        createMountPoints = mkOption {
-          type = types.bool;
-          default = false;
-          description = "Whether to create the mount points in the exports file at startup time.";
-        };
+    exports = mkOption {
+      type = types.lines;
+      default = "";
+      description = ''
+        Contents of the /etc/exports file.  See
+        <citerefentry><refentrytitle>exports</refentrytitle>
+        <manvolnum>5</manvolnum></citerefentry> for the format.
+      '';
+    };
 
-        mountdPort = mkOption {
-          type = types.nullOr types.int;
-          default = null;
-          example = 4002;
-          description = ''
-            Use fixed port for rpc.mountd, useful if server is behind firewall.
-          '';
-        };
+    hostName = mkOption {
+      type = types.nullOr types.str;
+      default = null;
+      description = ''
+        Hostname or address on which NFS requests will be accepted.
+        Default is all.  See the <option>-H</option> option in
+        <citerefentry><refentrytitle>nfsd</refentrytitle>
+        <manvolnum>8</manvolnum></citerefentry>.
+      '';
+    };
 
-        lockdPort = mkOption {
-          type = types.nullOr types.int;
-          default = null;
-          example = 4001;
-          description = ''
-            Use a fixed port for the NFS lock manager kernel module
-            (<literal>lockd/nlockmgr</literal>).  This is useful if the
-            NFS server is behind a firewall.
-          '';
-        };
+    nproc = mkOption {
+      type = types.int;
+      default = 8;
+      description = ''
+        Number of NFS server threads.  Defaults to the recommended value of 8.
+      '';
+    };
 
-        statdPort = mkOption {
-          type = types.nullOr types.int;
-          default = null;
-          example = 4000;
-          description = ''
-            Use a fixed port for <command>rpc.statd</command>. This is
-            useful if the NFS server is behind a firewall.
-          '';
-        };
+    createMountPoints = mkOption {
+      type = types.bool;
+      default = false;
+      description = "Whether to create the mount points in the exports file at startup time.";
+    };
 
-      };
+    mountdPort = mkOption {
+      type = types.nullOr types.int;
+      default = null;
+      example = 4002;
+      description = ''
+        Use fixed port for rpc.mountd, useful if server is behind firewall.
+      '';
+    };
 
+    lockdPort = mkOption {
+      type = types.nullOr types.int;
+      default = null;
+      example = 4001;
+      description = ''
+        Use a fixed port for the NFS lock manager kernel module
+        (<literal>lockd/nlockmgr</literal>).  This is useful if the
+        NFS server is behind a firewall.
+      '';
     };
 
+    statdPort = mkOption {
+      type = types.nullOr types.int;
+      default = null;
+      example = 4000;
+      description = ''
+        Use a fixed port for <command>rpc.statd</command>. This is
+        useful if the NFS server is behind a firewall.
+      '';
+    };
   };
 
 
@@ -115,61 +108,61 @@ in
 
   config = mkIf cfg.enable {
 
-    services.nfs.extraConfig = ''
-      [nfsd]
-      threads=${toString cfg.nproc}
-      ${optionalString (cfg.hostName != null) "host=${cfg.hostName}"}
-      ${cfg.extraNfsdConfig}
-
-      [mountd]
-      ${optionalString (cfg.mountdPort != null) "port=${toString cfg.mountdPort}"}
-
-      [statd]
-      ${optionalString (cfg.statdPort != null) "port=${toString cfg.statdPort}"}
-
-      [lockd]
-      ${optionalString (cfg.lockdPort != null) ''
-        port=${toString cfg.lockdPort}
-        udp-port=${toString cfg.lockdPort}
-      ''}
-    '';
-
-    services.rpcbind.enable = true;
+    services = {
+      nfs.settings = recursiveUpdate
+        {
+          nfsd = { threads = cfg.nproc; }
+            // optionalAttrs (cfg.hostName != null) { host = cfg.hostName; };
+          mountd = { }
+            // optionalAttrs (cfg.mountdPort != null) { port = cfg.mountdPort; };
+          statd = { }
+            // optionalAttrs (cfg.statdPort != null) { port = cfg.statdPort; };
+          lockd = { }
+            // optionalAttrs (cfg.lockdPort != null) {
+            port = cfg.lockdPort;
+            udp-port = cfg.lockdPort;
+          };
+        }
+        cfg.settings;
+
+      rpcbind.enable = true;
+    };
 
     boot.supportedFilesystems = [ "nfs" ]; # needed for statd and idmapd
 
     environment.etc.exports.source = exports;
 
-    systemd.services.nfs-server =
-      { enable = true;
-        wantedBy = [ "multi-user.target" ];
+    systemd = {
+      services = {
+        nfs-server = {
+          enable = true;
+          wantedBy = [ "multi-user.target" ];
+        };
 
-        preStart =
-          ''
-            mkdir -p /var/lib/nfs/v4recovery
-          '';
-      };
+        nfs-mountd = {
+          enable = true;
+          restartTriggers = [ exports ];
 
-    systemd.services.nfs-mountd =
-      { enable = true;
-        restartTriggers = [ exports ];
-
-        preStart =
-          ''
-            mkdir -p /var/lib/nfs
-
-            ${optionalString cfg.createMountPoints
-              ''
-                # create export directories:
-                # skip comments, take first col which may either be a quoted
-                # "foo bar" or just foo (-> man export)
-                sed '/^#.*/d;s/^"\([^"]*\)".*/\1/;t;s/[ ].*//' ${exports} \
-                | xargs -d '\n' mkdir -p
-              ''
-            }
+          preStart = optionalString cfg.createMountPoints ''
+            # create export directories:
+            # skip comments, take first col which may either be a quoted
+            # "foo bar" or just foo (-> man export)
+            sed '/^#.*/d;s/^"\([^"]*\)".*/\1/;t;s/[ ].*//' ${exports} \
+            | xargs -d '\n' mkdir -p
           '';
+        };
+
+        nfsdcld.serviceConfig = {
+          Type = "exec";
+          ExecStart = [ "" "${pkgs.nfs-utils}/bin/nfsdcld --foreground" ];
+        };
       };
 
+      tmpfiles.rules = [
+        "d ${libDir}            0755 - - - -"
+        "d ${libDir}/nfsdcld    0775 root nogroup - -"
+        "d ${libDir}/v4recovery 0755 - - - -"
+      ];
+    };
   };
-
 }
diff --git a/nixos/modules/tasks/filesystems/nfs.nix b/nixos/modules/tasks/filesystems/nfs.nix
index 38c3920a78ad..da5116813911 100644
--- a/nixos/modules/tasks/filesystems/nfs.nix
+++ b/nixos/modules/tasks/filesystems/nfs.nix
@@ -1,19 +1,20 @@
 { config, lib, pkgs, ... }:
 
-with lib;
-
 let
+  inherit (lib)
+    any optionalAttrs
+    mkDefault mkIf mkMerge mkOption literalExpression types;
 
   inInitrd = any (fs: fs == "nfs") config.boot.initrd.supportedFilesystems;
 
-  nfsStateDir = "/var/lib/nfs";
+  libDir = "/var/lib/nfs";
 
-  rpcMountpoint = "${nfsStateDir}/rpc_pipefs";
+  rpcMountpoint = "${libDir}/rpc_pipefs";
 
-  format = pkgs.formats.ini {};
+  format = pkgs.formats.ini { };
 
   idmapdConfFile = format.generate "idmapd.conf" cfg.idmapd.settings;
-  nfsConfFile = pkgs.writeText "nfs.conf" cfg.extraConfig;
+  nfsConfFile = format.generate "nfs.conf" cfg.settings;
   requestKeyConfFile = pkgs.writeText "request-key.conf" ''
     create id_resolver * * ${pkgs.nfs-utils}/bin/nfsidmap -t 600 %k %d
   '';
@@ -25,34 +26,33 @@ in
 {
   ###### interface
 
-  options = {
-    services.nfs = {
-      idmapd.settings = mkOption {
-        type = format.type;
-        default = {};
-        description = ''
-          libnfsidmap configuration. Refer to
-          <link xlink:href="https://linux.die.net/man/5/idmapd.conf"/>
-          for details.
-        '';
-        example = literalExpression ''
-          {
-            Translation = {
-              GSS-Methods = "static,nsswitch";
-            };
-            Static = {
-              "root/hostname.domain.com@REALM.COM" = "root";
-            };
-          }
-        '';
-      };
-      extraConfig = mkOption {
-        type = types.lines;
-        default = "";
-        description = ''
-          Extra nfs-utils configuration.
-        '';
-      };
+  options.services.nfs = {
+    idmapd.settings = mkOption {
+      type = format.type;
+      default = { };
+      description = ''
+        libnfsidmap configuration. Refer to
+        <link xlink:href="https://linux.die.net/man/5/idmapd.conf"/>
+        for details.
+      '';
+      example = literalExpression ''
+        {
+          Translation = {
+            GSS-Methods = "static,nsswitch";
+          };
+          Static = {
+            "root/hostname.domain.com@REALM.COM" = "root";
+          };
+        }
+      '';
+    };
+
+    settings = mkOption rec {
+      type = format.type;
+      default = { };
+      description = ''
+        Extra configuration options for /etc/nfs.conf.
+      '';
     };
   };
 
@@ -60,76 +60,81 @@ in
 
   config = mkIf (any (fs: fs == "nfs" || fs == "nfs4") config.boot.supportedFilesystems) {
 
-    services.rpcbind.enable = true;
-
-    services.nfs.idmapd.settings = {
-      General = mkMerge [
-        { Pipefs-Directory = rpcMountpoint; }
-        (mkIf (config.networking.domain != null) { Domain = config.networking.domain; })
-      ];
-      Mapping = {
-        Nobody-User = "nobody";
-        Nobody-Group = "nogroup";
-      };
-      Translation = {
-        Method = "nsswitch";
+    services = {
+      nfs.idmapd.settings = {
+        General = {
+          Pipefs-Directory = rpcMountpoint;
+        }
+        // optionalAttrs (config.networking.domain != null) { Domain = config.networking.domain; };
+        Mapping = {
+          Nobody-User = "nobody";
+          Nobody-Group = "nogroup";
+        };
+        Translation = {
+          Method = "nsswitch";
+        };
       };
+      rpcbind.enable = true;
     };
 
     system.fsPackages = [ pkgs.nfs-utils ];
 
     boot.initrd.kernelModules = mkIf inInitrd [ "nfs" ];
 
-    systemd.packages = [ pkgs.nfs-utils ];
-
-    environment.systemPackages = [ pkgs.keyutils ];
-
-    environment.etc = {
-      "idmapd.conf".source = idmapdConfFile;
-      "nfs.conf".source = nfsConfFile;
-      "request-key.conf".source = requestKeyConfFile;
+    environment = {
+      etc = {
+        "idmapd.conf".source = idmapdConfFile;
+        "nfs.conf".source = nfsConfFile;
+        "request-key.conf".source = requestKeyConfFile;
+      };
+      systemPackages = [ pkgs.keyutils ];
     };
 
-    systemd.services.nfs-blkmap =
-      { restartTriggers = [ nfsConfFile ];
-      };
+    systemd = {
+      packages = [ pkgs.nfs-utils ];
 
-    systemd.targets.nfs-client =
-      { wantedBy = [ "multi-user.target" "remote-fs.target" ];
-      };
+      services = {
+        nfs-blkmap = {
+          restartTriggers = [ nfsConfFile ];
+        };
 
-    systemd.services.nfs-idmapd =
-      { restartTriggers = [ idmapdConfFile ];
-      };
+        nfs-idmapd = {
+          restartTriggers = [ idmapdConfFile ];
+        };
 
-    systemd.services.nfs-mountd =
-      { restartTriggers = [ nfsConfFile ];
-        enable = mkDefault false;
-      };
+        nfs-mountd = {
+          restartTriggers = [ nfsConfFile ];
+          enable = mkDefault false;
+        };
 
-    systemd.services.nfs-server =
-      { restartTriggers = [ nfsConfFile ];
-        enable = mkDefault false;
-      };
+        nfs-server = {
+          restartTriggers = [ nfsConfFile ];
+          enable = mkDefault false;
+        };
 
-    systemd.services.auth-rpcgss-module =
-      {
-        unitConfig.ConditionPathExists = [ "" "/etc/krb5.keytab" ];
-      };
+        auth-rpcgss-module = {
+          unitConfig.ConditionPathExists = [ "" "/etc/krb5.keytab" ];
+        };
 
-    systemd.services.rpc-gssd =
-      { restartTriggers = [ nfsConfFile ];
-        unitConfig.ConditionPathExists = [ "" "/etc/krb5.keytab" ];
-      };
+        rpc-gssd = {
+          restartTriggers = [ nfsConfFile ];
+          unitConfig.ConditionPathExists = [ "" "/etc/krb5.keytab" ];
+        };
 
-    systemd.services.rpc-statd =
-      { restartTriggers = [ nfsConfFile ];
+        rpc-statd = {
+          restartTriggers = [ nfsConfFile ];
+        };
+      };
 
-        preStart =
-          ''
-            mkdir -p /var/lib/nfs/{sm,sm.bak}
-          '';
+      targets.nfs-client = {
+        wantedBy = [ "multi-user.target" "remote-fs.target" ];
       };
 
+      tmpfiles.rules = [
+        "d ${libDir}/sm     0700 nobody root - -"
+        "d ${libDir}/sm.bak 0700 nobody root - -"
+        "d ${rpcMountpoint}      0555 - - - -"
+      ];
+    };
   };
 }
