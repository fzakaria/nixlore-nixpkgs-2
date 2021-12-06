From: "lunik1" <ch.gpg@themaw.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dave: init
Date: Mon, 06 Dec 2021 18:57:36 +0000
Message-ID: <149102.patch.6a07fe2f2935@nixpkgs.nixlore.dev>
In-Reply-To: <149102@nixpkgs.nixlore.dev>
References: <149102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149102/commits/6a07fe2f2935e6818ec01db186628068f7a4d288
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aaron Andersen <aaron@fosslib.net>
---
 .../from_md/release-notes/rl-2205.section.xml |  12 +-
 .../manual/release-notes/rl-2205.section.md   |   3 +
 nixos/modules/module-list.nix                 |   1 +
 .../services/network-filesystems/dave.nix     | 159 ++++++++++++++++++
 4 files changed, 173 insertions(+), 2 deletions(-)
 create mode 100644 nixos/modules/services/network-filesystems/dave.nix

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
index c84a3e3b0193..80f5c1256111 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
@@ -19,8 +19,16 @@
   </section>
   <section xml:id="sec-release-22.05-new-services">
     <title>New Services</title>
-    <para>
-    </para>
+    <itemizedlist spacing="compact">
+      <listitem>
+        <para>
+          <link xlink:href="https://github.com/micromata/dave">dave</link>,
+          a totally simple and very easy to configure stand alone WebDAV
+          server. Available as
+          <link linkend="opt-dave.enable">dave</link>.
+        </para>
+      </listitem>
+    </itemizedlist>
   </section>
   <section xml:id="sec-release-22.05-incompatibilities">
     <title>Backward Incompatibilities</title>
diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
index 45ed69cf1b03..e4aed6f91a13 100644
--- a/nixos/doc/manual/release-notes/rl-2205.section.md
+++ b/nixos/doc/manual/release-notes/rl-2205.section.md
@@ -8,6 +8,9 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 ## New Services {#sec-release-22.05-new-services}
 
+- [dave](https://github.com/micromata/dave), a totally simple and very easy to
+  configure stand alone WebDAV server. Available as [dave](#opt-dave.enable).
+
 ## Backward Incompatibilities {#sec-release-22.05-incompatibilities}
 
 - `pkgs.ghc` now refers to `pkgs.targetPackages.haskellPackages.ghc`.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f36e7dd67eae..8000dd74c2e1 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -666,6 +666,7 @@
   ./services/monitoring/zabbix-proxy.nix
   ./services/monitoring/zabbix-server.nix
   ./services/network-filesystems/cachefilesd.nix
+  ./services/network-filesystems/dave.nix
   ./services/network-filesystems/davfs2.nix
   ./services/network-filesystems/drbd.nix
   ./services/network-filesystems/glusterfs.nix
diff --git a/nixos/modules/services/network-filesystems/dave.nix b/nixos/modules/services/network-filesystems/dave.nix
new file mode 100644
index 000000000000..23bb1a25f783
--- /dev/null
+++ b/nixos/modules/services/network-filesystems/dave.nix
@@ -0,0 +1,159 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.dave;
+  settingsFormat = pkgs.formats.yaml { };
+in
+{
+  options.services.dave = {
+    enable = mkEnableOption "dave WebDAV server";
+
+    user = mkOption {
+      type = types.str;
+      default = "dave-webdav";
+      description = ''
+        User account under which dave runs.
+
+        <note><para>
+          If left as the default value this user will automatically be created
+          on system activation, otherwise you are responsible for
+          ensuring the user exists before the dave service starts.
+        </para></note>
+      '';
+    };
+
+    group = mkOption {
+      type = types.str;
+      default = "dave-webdav";
+      description = ''
+        Group under which dave runs.
+
+        <note><para>
+          If left as the default value this user will automatically be created
+          on system activation, otherwise you are responsible for
+          ensuring the user exists before the dave service starts.
+        </para></note>
+      '';
+    };
+
+    openFirewall = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Whether to automatically open the specified ports in the firewall.
+      '';
+    };
+
+    settings = mkOption {
+      type = types.submodule {
+        freeformType = settingsFormat.type;
+
+        options = {
+          address = mkOption {
+            type = types.str;
+            default = "127.0.0.1";
+            description = "The bind address.";
+          };
+          port = mkOption {
+            type = types.port;
+            default = 8000;
+            description = "The listening port.";
+          };
+          dir = mkOption {
+            type = types.str;
+            description = "The provided base dir.";
+          };
+        };
+      };
+      default = { };
+      example = {
+        address = "127.0.0.1";
+        port = 8000;
+        dir = "/home/webdav";
+        prefix = "/webdav";
+        users = {
+          user = {
+            password =
+              "$2a$10$yITzSSNJZAdDZs8iVBQzkuZCzZ49PyjTiPIrmBUKUpB0pwX7eySvW";
+            subdir = "/user";
+          };
+          admin = {
+            password =
+              "$2a$10$DaWhagZaxWnWAOXY0a55.eaYccgtMOL3lGlqI3spqIBGyM0MD.EN6";
+          };
+        };
+      };
+      description = ''
+        Configuration for dave. See
+        <link xlink:href="https://github.com/micromata/dave/blob/master/Readme.md"/>
+        for supported values.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    users = {
+      users = mkIf (cfg.user == "dave-webdav") {
+        dave-webdav = {
+          description = "dave webdav server user";
+          isSystemUser = true;
+          group = cfg.group;
+        };
+      };
+      groups = mkIf (cfg.group == "dave-webdav") { dave-webdav = { }; };
+    };
+
+    systemd =
+      let workDir = "/run/dave";
+      in
+      {
+        services.dave = {
+          description = "dave - The simple webdav server";
+          after = [ "network.target" ];
+          wantedBy = [ "multi-user.target" ];
+          serviceConfig = {
+            ExecStart = "${pkgs.dave}/bin/dave";
+            WorkingDirectory = workDir;
+
+            User = cfg.user;
+            Group = cfg.group;
+
+            CapabilityBoundingSet = "";
+            LockPersonality = true;
+            MemoryDenyWriteExecute = true;
+            NoNewPrivileges = true;
+            PrivateDevices = true;
+            PrivateTmp = true;
+            ProcSubset = "pid";
+            ProtectClock = true;
+            ProtectControlGroups = true;
+            ProtectHostname = true;
+            ProtectKernelLogs = true;
+            ProtectKernelModules = true;
+            ProtectKernelTunables = true;
+            ProtectProc = "invisible";
+            ProtectSystem = "strict";
+            ReadWritePaths = [ cfg.settings.dir ];
+            RemoveIPC = true;
+            RestrictNamespaces = true;
+            RestrictRealtime = true;
+            RestrictSUIDSGID = true;
+            SystemCallArchitectures = "native";
+            SystemCallErrorNumber = "EPERM";
+            SystemCallFilter = "@system-service";
+          };
+        };
+
+        tmpfiles.rules = [
+          "L+ ${workDir}/config.yaml - - - - ${
+          settingsFormat.generate "dave-config" cfg.settings
+        }"
+        ];
+      };
+
+    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.settings.port ];
+  };
+}
+
