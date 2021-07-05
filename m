From: "Alex Zero" <joseph@marsden.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fort-validator: init at 1.5.0
Date: Mon, 05 Jul 2021 23:11:34 +0000
Message-ID: <129389.patch.baa2d9dcf0a5@nixpkgs.nixlore.dev>
In-Reply-To: <129389@nixpkgs.nixlore.dev>
References: <129389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129389/commits/baa2d9dcf0a5873671b693b8a51471c46b5fd987
X-GitHub-Login: RealityAnomaly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/release-notes/rl-2111.section.xml |   7 +
 .../manual/release-notes/rl-2111.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../services/networking/fort-validator.nix    | 149 ++++++++++++++++++
 .../networking/fort-validator/default.nix     |  41 +++++
 pkgs/top-level/all-packages.nix               |   2 +
 6 files changed, 202 insertions(+)
 create mode 100644 nixos/modules/services/networking/fort-validator.nix
 create mode 100644 pkgs/tools/networking/fort-validator/default.nix

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
index a95b1dd66b96..3f6ee2f87a56 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
@@ -34,6 +34,13 @@
           <link xlink:href="options.html#opt-services.brtbk.instances">services.btrbk</link>.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          <link xlink:href="https://fortproject.net/en/validator">fort-validator</link>,
+          a RPKI validator and RTR server. Available as
+          <link xlink:href="options.html#opt-services.networking.fort-validator.enable">services.networking.fort-validator</link>.
+        </para>
+      </listitem>
       <listitem>
         <para>
           <link xlink:href="https://github.com/maxmind/geoipupdate">geoipupdate</link>,
diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
index be46591dfa16..674371732fa9 100644
--- a/nixos/doc/manual/release-notes/rl-2111.section.md
+++ b/nixos/doc/manual/release-notes/rl-2111.section.md
@@ -12,6 +12,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - [btrbk](https://digint.ch/btrbk/index.html), a backup tool for btrfs subvolumes, taking advantage of btrfs specific capabilities to create atomic snapshots and transfer them incrementally to your backup locations. Available as [services.btrbk](options.html#opt-services.brtbk.instances).
 
+- [fort-validator](https://fortproject.net/en/validator), a RPKI validator and RTR server. Available as [services.networking.fort-validator](options.html#opt-services.networking.fort-validator.enable).
+
 - [geoipupdate](https://github.com/maxmind/geoipupdate), a GeoIP database updater from MaxMind. Available as [services.geoipupdate](options.html#opt-services.geoipupdate.enable).
 
 - [sourcehut](https://sr.ht), a collection of tools useful for software development. Available as [services.sourcehut](options.html#opt-services.sourcehut.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 980e7027c98c..5e8ed5b071f1 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -694,6 +694,7 @@
   ./services/networking/fireqos.nix
   ./services/networking/firewall.nix
   ./services/networking/flannel.nix
+  ./services/networking/fort-validator.nix
   ./services/networking/freenet.nix
   ./services/networking/freeradius.nix
   ./services/networking/gateone.nix
diff --git a/nixos/modules/services/networking/fort-validator.nix b/nixos/modules/services/networking/fort-validator.nix
new file mode 100644
index 000000000000..ac49b619774b
--- /dev/null
+++ b/nixos/modules/services/networking/fort-validator.nix
@@ -0,0 +1,149 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+let
+  cfg = config.services.networking.fort-validator;
+in
+{
+  options = {
+    services.networking.fort-validator = {
+      enable = mkEnableOption "FORT Validator";
+
+      acceptArinRpa = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          By enabling this option you agree to be bound by
+          the <link xlink:href="https://www.arin.net/resources/manage/rpki/rpa.pdf">ARIN RPA</link>.
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    users = {
+      users.fort-validator = {
+        name = "fort-validator";
+        group = "fort-validator";
+        isSystemUser = true;
+        description = "FORT Validator user";
+      };
+
+      groups.fort-validator = { };
+    };
+
+    systemd = {
+      services = {
+        init-fort-tals = {
+          description = "Create and download RPKI TALs for FORT.";
+
+          wantedBy = [ "multi-user.target" ];
+          wants = [ "network-online.target" ];
+          after = [ "network-online.target" ];
+
+          serviceConfig = {
+            Type = "oneshot";
+            User = "fort-validator";
+            Group = "fort-validator";
+          };
+
+          script =
+            let
+              rpaResult = if cfg.acceptArinRpa then "yes" else "no";
+            in
+            ''
+              TALS_DIR="/var/lib/fort/tals"
+              if [ ! -d "$TALS_DIR" ]; then
+                  mkdir -p "$TALS_DIR"
+                  printf '${rpaResult}\n' | ${pkgs.fort-validator}/bin/fort --init-tals --tal "$TALS_DIR"
+              else
+                  echo "skipping: TALs already loaded"
+              fi
+            '';
+        };
+
+        fort-validator = {
+          description = "FORT Validator";
+
+          wantedBy = [ "multi-user.target" ];
+          wants = [ "network-online.target" ];
+          after = [ "network-online.target" ];
+
+          path = [ pkgs.rsync ];
+
+          serviceConfig = {
+            User = "fort-validator";
+            Group = "fort-validator";
+            ReadWritePaths = "/var/lib/fort";
+            ExecStart = "${pkgs.fort-validator}/bin/fort --tal /var/lib/fort/tals --local-repository /var/lib/fort/cache --server.address \"127.0.0.1,::1\" --server.port 3323";
+            ExecReload = "${pkgs.coreutils}/bin/kill -SIGHUP $MAINPID";
+            KillSignal = "SIGINT";
+            TimeoutStopSec = "30s";
+            Restart = "always";
+
+            # Hardening
+            CapabilityBoundingSet = "";
+            DeviceAllow = "";
+            IPAddressDeny = [ "" ];
+            KeyringMode = "private";
+            LockPersonality = true;
+            MemoryDenyWriteExecute = true;
+            NoNewPrivileges = true;
+            NotifyAccess = "none";
+            ProcSubset = "pid";
+            RemoveIPC = true;
+
+            PrivateDevices = true;
+            PrivateMounts = true;
+            PrivateNetwork = "no";
+            PrivateTmp = true;
+            PrivateUsers = true;
+
+            ProtectClock = true;
+            ProtectControlGroups = true;
+            ProtectHome = true;
+            ProtectKernelLogs = true;
+            ProtectKernelModules = true;
+            ProtectKernelTunables = true;
+            ProtectHostname = true;
+            ProtectProc = "invisible";
+            ProtectSystem = "strict";
+            RestrictAddressFamilies = [ "AF_INET" "AF_INET6" ];
+            RestrictNamespaces = true;
+            RestrictRealtime = true;
+            RestrictSUIDSGID = true;
+
+            # requires the ipc syscall in order to not crash
+            SystemCallFilter = [
+              "@system-service"
+              "~@aio"
+              "~@clock"
+              "~@cpu-emulation"
+              "~@chown"
+              "~@debug"
+              "~@keyring"
+              "~@memlock"
+              "~@module"
+              "~@mount"
+              "~@raw-io"
+              "~@reboot"
+              "~@swap"
+              "~@privileged"
+              "~@resources"
+              "~@setuid"
+              "~@sync"
+              "~@timer"
+            ];
+            SystemCallArchitectures = "native";
+            SystemCallErrorNumber = "EPERM";
+          };
+        };
+      };
+
+      tmpfiles.rules = [
+        "d /var/lib/fort 0755 fort-validator fort-validator - -"
+        "z /var/lib/fort 0755 fort-validator fort-validator - -"
+      ];
+    };
+  };
+}
diff --git a/pkgs/tools/networking/fort-validator/default.nix b/pkgs/tools/networking/fort-validator/default.nix
new file mode 100644
index 000000000000..0245829acb3b
--- /dev/null
+++ b/pkgs/tools/networking/fort-validator/default.nix
@@ -0,0 +1,41 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, jansson
+, rsync
+, curl
+, libxml2
+, pkg-config
+, autoreconfHook
+}:
+
+stdenv.mkDerivation rec {
+  pname = "fort-validator";
+  version = "1.5.0";
+
+  src = fetchFromGitHub {
+    owner = "NICMx";
+    repo = "FORT-validator";
+    rev = "v${version}";
+    sha256 = "sha256-sldN/xg+agdunTln2q03XEjSwyDtDJucv+9YizP4nw8=";
+  };
+
+  buildInputs = [
+    jansson
+    rsync
+    curl
+    libxml2
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    autoreconfHook
+  ];
+
+  meta = with lib; {
+    description = "An RPKI Validator and RTR Server, part of the FORT project";
+    homepage = "https://fortproject.net/en/validator";
+    license = licenses.mit;
+    maintainers = with maintainers; [ citadelcore ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fa17692f12f0..95872e8ccabb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4801,6 +4801,8 @@ in
 
   flvstreamer = callPackage ../tools/networking/flvstreamer { };
 
+  fort-validator = callPackage ../tools/networking/fort-validator { };
+
   hmetis = pkgsi686Linux.callPackage ../applications/science/math/hmetis { };
 
   libbsd = callPackage ../development/libraries/libbsd { };
