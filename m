From: "Alex Zero" <joseph@marsden.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/security/sgx: init
Date: Tue, 06 Jul 2021 12:30:15 +0000
Message-ID: <129432.patch.319c9ae5821f@nixpkgs.nixlore.dev>
In-Reply-To: <129432@nixpkgs.nixlore.dev>
References: <129432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129432/commits/319c9ae5821f8a053deccb1ef36a9269ef051cc2
X-GitHub-Login: RealityAnomaly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/release-notes/rl-2111.section.xml |   8 +
 .../manual/release-notes/rl-2111.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/security/sgx.nix                | 167 ++++++++++++++++++
 4 files changed, 178 insertions(+)
 create mode 100644 nixos/modules/security/sgx.nix

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
index 7d046d39de75..84870f7c454c 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
@@ -57,6 +57,14 @@
           <link xlink:href="options.html#opt-networking.ucarp.enable">networking.ucarp</link>.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          <link xlink:href="https://software.intel.com/content/www/us/en/develop/topics/software-guard-extensions.html">sgx</link>,
+          support for Intel’s Software Guard Extensions (SGX) subsystem,
+          on supported platforms. Available as
+          <link xlink:href="options.html#opt-security.sgx.enable">security.sgx</link>.
+        </para>
+      </listitem>
       <listitem>
         <para>
           Users of flashrom should migrate to
diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
index 96854ffdd745..dffb10cdef29 100644
--- a/nixos/doc/manual/release-notes/rl-2111.section.md
+++ b/nixos/doc/manual/release-notes/rl-2111.section.md
@@ -18,6 +18,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - [ucarp](https://download.pureftpd.org/pub/ucarp/README), an userspace implementation of the Common Address Redundancy Protocol (CARP). Available as [networking.ucarp](options.html#opt-networking.ucarp.enable).
 
+- [sgx](https://software.intel.com/content/www/us/en/develop/topics/software-guard-extensions.html), support for Intel's Software Guard Extensions (SGX) subsystem, on supported platforms. Available as [security.sgx](options.html#opt-security.sgx.enable).
+
 - Users of flashrom should migrate to [programs.flashrom.enable](options.html#opt-programs.flashrom.enable) and add themselves to the `flashrom` group to be able to access programmers supported by flashrom.
 
 ## Backward Incompatibilities {#sec-release-21.11-incompatibilities}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 980e7027c98c..17982c0f970e 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -231,6 +231,7 @@
   ./security/polkit.nix
   ./security/rngd.nix
   ./security/rtkit.nix
+  ./security/sgx.nix
   ./security/wrappers/default.nix
   ./security/sudo.nix
   ./security/doas.nix
diff --git a/nixos/modules/security/sgx.nix b/nixos/modules/security/sgx.nix
new file mode 100644
index 000000000000..cfc50a806ed4
--- /dev/null
+++ b/nixos/modules/security/sgx.nix
@@ -0,0 +1,167 @@
+{ config, lib, pkgs, ... }:
+with lib;
+let
+  cfg = config.security.sgx;
+in
+{
+  options.security.sgx = {
+    enable = mkEnableOption "Intel SGX";
+
+    config = mkOption {
+      type = types.lines;
+      default = "";
+      description = "Configuration for the SGX daemon.";
+    };
+
+    packages = {
+      psw = mkOption {
+        default = pkgs.intel-sgx-psw;
+        defaultText = "pkgs.intel-sgx-psw";
+        description = "The SGX PSW (platform software) package to use.";
+      };
+
+      sdk = mkOption {
+        default = pkgs.intel-sgx-sdk;
+        defaultText = "pkgs.intel-sgx-sdk";
+        description = "The SGX SDK (software development kit) package to use.";
+      };
+
+      driver = mkOption {
+        type = types.package;
+        default = pkgs.linuxPackages.isgx;
+        defaultText = "pkgs.linuxPackages.isgx";
+        description = "The SGX driver package to use.";
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    boot.extraModulePackages = [ cfg.packages.driver ];
+    services.udev.packages = [ cfg.packages.psw ];
+
+    # aesmd depends on auditd
+    security.auditd.enable = true;
+
+    # write service config file
+    environment.etc."aesmd.conf".text = cfg.config;
+
+    # create service user and groups
+    users = {
+      users.aesmd = {
+        group = "aesmd";
+        isSystemUser = true;
+        extraGroups = [ "sgx_prv" ];
+        description = "Intel SGX Service Account";
+      };
+
+      groups = {
+        aesmd = { };
+        sgx_prv = { };
+      };
+    };
+
+    systemd.services.aesmd =
+      let
+        path = "${cfg.packages.psw}/aesm";
+      in
+      {
+        description = "Intel(R) Architectural Enclave Service Manager";
+        after = [ "syslog.target" "network.target" "auditd.service" ];
+        wantedBy = [ "multi-user.target" ];
+
+        # restart when config file changes
+        restartTriggers = [ config.environment.etc."aesmd.conf".source ];
+
+        environment = {
+          NAME = "aesm_service";
+          AESM_PATH = "/var/opt/aesmd";
+          LD_LIBRARY_PATH = "${cfg.packages.psw}/lib:${path}";
+        };
+
+        serviceConfig = {
+          ExecStart = "${path}/aesm_service --no-daemon";
+          ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
+          ExecStartPre = [ "${pkgs.coreutils}/bin/mkdir -p /var/opt/aesmd/data /var/opt/aesmd/fwdir/data" ];
+
+          Restart = "on-failure";
+          RestartSec = "15s";
+
+          # environment
+          User = "aesmd";
+          Group = "aesmd";
+
+          WorkingDirectory = "/var/opt/aesmd";
+          RuntimeDirectory = "aesmd";
+          RuntimeDirectoryMode = "0755";
+          ReadWritePaths = [ "/var/opt/aesmd" ];
+
+          # Hardening
+          CapabilityBoundingSet = "";
+          DevicePolicy = "closed";
+          DeviceAllow = [
+            "/dev/isgx rw"
+            "/dev/sgx rw"
+            "/dev/sgx/enclave rw"
+            "/dev/sgx/provision rw"
+          ];
+          IPAddressDeny = "any";
+          KeyringMode = "private";
+          LockPersonality = true;
+          MemoryDenyWriteExecute = false;
+          NoNewPrivileges = true;
+          NotifyAccess = "none";
+          ProcSubset = "pid";
+          RemoveIPC = true;
+
+          PrivateDevices = false;
+          PrivateMounts = true;
+          PrivateNetwork = false;
+          PrivateTmp = true;
+          PrivateUsers = true;
+
+          ProtectClock = true;
+          ProtectControlGroups = true;
+          ProtectHome = true;
+          ProtectKernelLogs = true;
+          ProtectKernelModules = true;
+          ProtectKernelTunables = true;
+          ProtectHostname = true;
+          ProtectProc = "invisible";
+          ProtectSystem = "strict";
+          RestrictAddressFamilies = [ "AF_UNIX" ];
+          RestrictNamespaces = true;
+          RestrictRealtime = true;
+          RestrictSUIDSGID = true;
+
+          # needs the ipc syscall in order to run
+          SystemCallFilter = [
+            "@system-service"
+            "~@aio"
+            "~@clock"
+            "~@cpu-emulation"
+            "~@chown"
+            "~@debug"
+            "~@keyring"
+            "~@memlock"
+            "~@module"
+            "~@mount"
+            "~@raw-io"
+            "~@reboot"
+            "~@swap"
+            "~@privileged"
+            "~@resources"
+            "~@setuid"
+            "~@sync"
+            "~@timer"
+          ];
+          SystemCallArchitectures = "native";
+          SystemCallErrorNumber = "EPERM";
+        };
+      };
+
+    systemd.tmpfiles.rules = [
+      "d /var/opt/aesmd 0750 aesmd aesmd - -"
+      "z /var/opt/aesmd 0750 aesmd aesmd - -"
+    ];
+  };
+}
