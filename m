From: "Alex Zero" <joseph@marsden.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hp-ams: init at 2.8.3
Date: Tue, 06 Jul 2021 10:30:01 +0000
Message-ID: <129423.patch.c329de75e267@nixpkgs.nixlore.dev>
In-Reply-To: <129423@nixpkgs.nixlore.dev>
References: <129423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129423/commits/c329de75e26749e393e1f14ef3b0451b5abe0d60
X-GitHub-Login: RealityAnomaly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/release-notes/rl-2111.section.xml |  8 ++
 .../manual/release-notes/rl-2111.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/hardware/hp-ams.nix    | 97 +++++++++++++++++++
 pkgs/os-specific/linux/hp-ams/default.nix     | 30 ++++++
 pkgs/top-level/all-packages.nix               |  2 +
 6 files changed, 140 insertions(+)
 create mode 100644 nixos/modules/services/hardware/hp-ams.nix
 create mode 100644 pkgs/os-specific/linux/hp-ams/default.nix

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
index a95b1dd66b96..1b0d955ad15f 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
@@ -41,6 +41,14 @@
           <link xlink:href="options.html#opt-services.geoipupdate.enable">services.geoipupdate</link>.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          <link xlink:href="https://buy.hpe.com/uk/en/software/server-management-software/server-ilo-management/ilo-management-engine/hpe-agentless-management/p/5219980">hp-ams</link>,
+          the HP Agentless Management Service for ProLiant servers.
+          Available as
+          <link xlink:href="options.html#opt-services.hardware.hp-ams.enable">services.hardware.hp-ams</link>.
+        </para>
+      </listitem>
       <listitem>
         <para>
           <link xlink:href="https://sr.ht">sourcehut</link>, a
diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
index be46591dfa16..71c7db431178 100644
--- a/nixos/doc/manual/release-notes/rl-2111.section.md
+++ b/nixos/doc/manual/release-notes/rl-2111.section.md
@@ -14,6 +14,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - [geoipupdate](https://github.com/maxmind/geoipupdate), a GeoIP database updater from MaxMind. Available as [services.geoipupdate](options.html#opt-services.geoipupdate.enable).
 
+- [hp-ams](https://buy.hpe.com/uk/en/software/server-management-software/server-ilo-management/ilo-management-engine/hpe-agentless-management/p/5219980), the HP Agentless Management Service for ProLiant servers. Available as [services.hardware.hp-ams](options.html#opt-services.hardware.hp-ams.enable).
+
 - [sourcehut](https://sr.ht), a collection of tools useful for software development. Available as [services.sourcehut](options.html#opt-services.sourcehut.enable).
 
 - [ucarp](https://download.pureftpd.org/pub/ucarp/README), an userspace implementation of the Common Address Redundancy Protocol (CARP). Available as [networking.ucarp](options.html#opt-networking.ucarp.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 980e7027c98c..0a70e20c059d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -391,6 +391,7 @@
   ./services/hardware/fancontrol.nix
   ./services/hardware/freefall.nix
   ./services/hardware/fwupd.nix
+  ./services/hardware/hp-ams.nix
   ./services/hardware/illum.nix
   ./services/hardware/interception-tools.nix
   ./services/hardware/irqbalance.nix
diff --git a/nixos/modules/services/hardware/hp-ams.nix b/nixos/modules/services/hardware/hp-ams.nix
new file mode 100644
index 000000000000..7c4a426a01de
--- /dev/null
+++ b/nixos/modules/services/hardware/hp-ams.nix
@@ -0,0 +1,97 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+let
+  cfg = config.services.hardware.hp-ams;
+
+  fake-dpkg-query = pkgs.writeScriptBin "dpkg-query" ''
+    #!${pkgs.runtimeShell}
+    # returns nothing for now
+  '';
+in
+{
+  options = {
+    services.hardware.hp-ams = {
+      enable = mkEnableOption "HP Agentless Management Service";
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.services.hp-ams = {
+      description = "HP Agentless Management Service for ProLiant";
+      wantedBy = [ "multi-user.target" ];
+
+      path = [ fake-dpkg-query ];
+
+      serviceConfig = {
+        ExecStart = "${pkgs.hp-ams}/sbin/amsHelper -I0 -L -f";
+        ExecReload = "${pkgs.coreutils}/bin/kill -SIGHUP $MAINPID";
+
+        Restart = "on-failure";
+        RestartSec = "15s";
+
+        # Hardening
+        CapabilityBoundingSet = "CAP_SYS_ADMIN";
+        DevicePolicy = "closed";
+        DeviceAllow = [
+          "char-hpilo"
+          "char-ipmidev"
+        ];
+        IPAddressDeny = "any";
+        KeyringMode = "private";
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        NoNewPrivileges = true;
+        NotifyAccess = "none";
+        ProcSubset = "all";
+        RemoveIPC = true;
+
+        PrivateDevices = false;
+        PrivateMounts = true;
+        PrivateNetwork = false;
+        PrivateTmp = true;
+        PrivateUsers = false;
+
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectHostname = true;
+        ProtectProc = "invisible";
+        ProtectSystem = "strict";
+        RestrictAddressFamilies = "";
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+
+        SystemCallFilter = [
+          "@system-service"
+          "~@aio"
+          "~@clock"
+          "~@cpu-emulation"
+          "~@chown"
+          "~@debug"
+          "~@keyring"
+          "~@memlock"
+          "~@module"
+          "~@mount"
+          "~@raw-io"
+          "~@reboot"
+          "~@swap"
+          "~@privileged"
+          "~@resources"
+          "~@setuid"
+          "~@sync"
+          "~@timer"
+        ];
+        SystemCallArchitectures = "native";
+        SystemCallErrorNumber = "EPERM";
+      };
+    };
+
+    # fake this for amsHelper, otherwise it will segfault
+    environment.etc."debian_version".text = "10.9";
+  };
+}
diff --git a/pkgs/os-specific/linux/hp-ams/default.nix b/pkgs/os-specific/linux/hp-ams/default.nix
new file mode 100644
index 000000000000..b62f036013a1
--- /dev/null
+++ b/pkgs/os-specific/linux/hp-ams/default.nix
@@ -0,0 +1,30 @@
+{ lib, stdenv, autoPatchelfHook, dpkg, fetchurl }:
+
+stdenv.mkDerivation rec {
+  pname = "hp-ams";
+  version = "2.8.3";
+
+  src = fetchurl {
+    url = "http://downloads.linux.hpe.com/SDR/repo/mcp/debian/pool/non-free/hp-ams_2.8.3-3056.1ubuntu16_amd64.deb";
+    sha256 = "sha256-6EwGC1IsMX1/aN/Qp2+NK+dvyXYsZXsm8E3uHfQSXik=";
+  };
+
+  dontUnpack = true;
+  dontBuild = true;
+  dontStrip = true;
+
+  nativeBuildInputs = [ autoPatchelfHook dpkg ];
+
+  installPhase = ''
+    mkdir -p $out
+    dpkg -x $src $out
+  '';
+
+  meta = with lib; {
+    description = "HP Agentless Management Service for ProLiant";
+    homepage = "https://buy.hpe.com/uk/en/software/server-management-software/server-ilo-management/ilo-management-engine/hpe-agentless-management/p/5219980";
+    license = licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [ citadelcore ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index be0b60596998..9b42c175fb59 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20572,6 +20572,8 @@ in
 
   hostapd = callPackage ../os-specific/linux/hostapd { };
 
+  hp-ams = callPackage ../os-specific/linux/hp-ams { };
+
   htop = callPackage ../tools/system/htop {
     inherit (darwin) IOKit;
   };
