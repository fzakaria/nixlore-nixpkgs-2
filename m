From: "Fiona Weber" <git@vidister.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpki-client: init at 8.0
Date: Sun, 23 Oct 2022 22:50:31 +0000
Message-ID: <197445.patch.03e9f77a167a@nixpkgs.nixlore.dev>
In-Reply-To: <197445@nixpkgs.nixlore.dev>
References: <197445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197445/commits/03e9f77a167ac2f99ede486b6128434f769496de
X-GitHub-Login: unfokus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the OpenBSD RPKI Validator

* add pkg rpki-client
* add module rpki-client
* add pkg rpki-arin-tal (unfree)
---
 .../from_md/release-notes/rl-2211.section.xml |   9 ++
 .../manual/release-notes/rl-2211.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../services/networking/rpki-client.nix       | 114 ++++++++++++++++++
 .../networking/rpki-arin-tal/default.nix      |  36 ++++++
 pkgs/tools/networking/rpki-client/default.nix |  34 ++++++
 pkgs/top-level/all-packages.nix               |   4 +
 7 files changed, 200 insertions(+)
 create mode 100644 nixos/modules/services/networking/rpki-client.nix
 create mode 100644 pkgs/tools/networking/rpki-arin-tal/default.nix
 create mode 100644 pkgs/tools/networking/rpki-client/default.nix

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
index f0cd6e933293..a7038e7daa09 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
@@ -307,6 +307,15 @@
           <link linkend="opt-services.ntfy-sh.enable">services.ntfy-sh</link>
         </para>
       </listitem>
+      <listitem>
+        <para>
+          <link xlink:href="https://rpki-client.org/">rpki-client</link>
+          the OpenBSD validator for RPKI Route Origin Authorizations.
+          Can be used to generate filter config for BGP routing daemons.
+          Available as
+          <link linkend="opt-services.rpki-client.enable">services.rpki-client</link>.
+        </para>
+      </listitem>
       <listitem>
         <para>
           <link xlink:href="https://git.sr.ht/~migadu/alps">alps</link>,
diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
index 93faf15f9d1f..d3c547e1be98 100644
--- a/nixos/doc/manual/release-notes/rl-2211.section.md
+++ b/nixos/doc/manual/release-notes/rl-2211.section.md
@@ -112,6 +112,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - [ntfy.sh](https://ntfy.sh), a push notification service. Available as [services.ntfy-sh](#opt-services.ntfy-sh.enable)
 
+- [rpki-client](https://rpki-client.org/) the OpenBSD validator for RPKI Route Origin Authorizations. Can be used to generate filter config for BGP routing daemons. Available as [services.rpki-client](#opt-services.rpki-client.enable).
+
 - [alps](https://git.sr.ht/~migadu/alps), a simple and extensible webmail. Available as [services.alps](#opt-services.alps.enable).
 
 - [endlessh-go](https://github.com/shizunge/endlessh-go), an SSH tarpit that exposes Prometheus metrics. Available as [services.endlessh-go](#opt-services.endlessh-go.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 1a87df989769..ac6e6c53a576 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -922,6 +922,7 @@
   ./services/networking/robustirc-bridge.nix
   ./services/networking/routedns.nix
   ./services/networking/rpcbind.nix
+  ./services/networking/rpki-client.nix
   ./services/networking/rxe.nix
   ./services/networking/sabnzbd.nix
   ./services/networking/seafile.nix
diff --git a/nixos/modules/services/networking/rpki-client.nix b/nixos/modules/services/networking/rpki-client.nix
new file mode 100644
index 000000000000..db82b0275e81
--- /dev/null
+++ b/nixos/modules/services/networking/rpki-client.nix
@@ -0,0 +1,114 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+let
+  cfg = config.services.rpki-client;
+  tals = [
+    "${cfg.package}/etc/rpki/afrinic.tal" "${cfg.package}/etc/rpki/apnic.tal"
+    "${cfg.package}/etc/rpki/lacnic.tal" "${cfg.package}/etc/rpki/ripe.tal" ]
+    ++ optional cfg.accept-arin-rpa "${pkgs.rpki-arin-tal}/arin.tal"
+    ++ cfg.additional-tals;
+in {
+  options = {
+    services.rpki-client = {
+      enable = mkEnableOption (lib.mdDoc "Enable OpenBSD rpki-client");
+
+      package = mkOption {
+        description = lib.mdDoc "OpenBSD rpki-client";
+        type = types.package;
+        default = pkgs.rpki-client;
+        defaultText = literalExpression "pkgs.rpki-client";
+      };
+
+      accept-arin-rpa = mkOption {
+        description = lib.mdDoc "Accept the ARIN RPA and download the ARIN TAL";
+        type = types.bool;
+        default = false;
+      };
+
+      additional-tals = mkOption {
+        description = lib.mdDoc "List of additional RFC7730 TAL files to be used";
+        type = types.listOf types.str;
+        default = [ ];
+      };
+
+      user = mkOption {
+        type = types.str;
+        default = "rpki-client";
+        description = lib.mdDoc "User account under which rpki-client is started.";
+      };
+
+      group = mkOption {
+        type = types.str;
+        default = "rpki-client";
+        description = lib.mdDoc "Group under which rpki-client is started.";
+      };
+
+      interval = mkOption {
+        default = "1h";
+        type = types.str;
+        description = lib.mdDoc ''
+          The interval at which to run rpki-client and update the lists.
+          See {command}`man 7 systemd.time` for the format.
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    systemd.services.rpki-client = {
+      description = "OpenBSD rpki-client";
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        Type = "oneshot";
+        User = cfg.user;
+        Group = cfg.group;
+        ExecStart = "${cfg.package}/bin/rpki-client${concatMapStrings (x: " -t " + x) tals}";
+        CacheDirectory = "rpki-client";
+        StateDirectory = "rpki-client";
+        PrivateDevices = "yes";
+        PrivateTmp = "yes";
+        ProtectClock = "yes";
+        ProtectControlGroups = "yes";
+        ProtectHome = "yes";
+        ProtectHostname = "yes";
+        ProtectKernelLogs = "yes";
+        ProtectKernelModules = "yes";
+        ProtectKernelTunables = "yes";
+        ProtectSystem = "strict";
+        RestrictAddressFamilies = "AF_INET AF_INET6 AF_UNIX";
+        RestrictNamespaces = "yes";
+        RestrictRealtime = "yes";
+        RestrictSUIDSGID = "yes";
+        LockPersonality = "yes";
+        MemoryDenyWriteExecute = "yes";
+        NoNewPrivileges = "yes";
+        CapabilityBoundingSet = "";
+        SystemCallArchitectures = "native";
+        SystemCallErrorNumber = "EPERM";
+        SystemCallFilter = "@system-service";
+      };
+    };
+
+    systemd.timers.rpki-client = {
+      description = "Run rpki-client";
+      wantedBy = [ "timers.target" ];
+      timerConfig = {
+        OnBootSec = cfg.interval;
+        OnUnitInactiveSec = cfg.interval;
+      };
+    };
+
+    users = {
+      users.rpki-client = mkIf (cfg.user == "rpki-client") {
+        description = "OpenBSD rpki-client";
+        group = cfg.group;
+        isSystemUser = true;
+      };
+      groups.rpki-client = mkIf (cfg.group == "rpki-client") { };
+    };
+  };
+}
diff --git a/pkgs/tools/networking/rpki-arin-tal/default.nix b/pkgs/tools/networking/rpki-arin-tal/default.nix
new file mode 100644
index 000000000000..4f6edf20ccd6
--- /dev/null
+++ b/pkgs/tools/networking/rpki-arin-tal/default.nix
@@ -0,0 +1,36 @@
+{ lib, stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  pname = "rpki-arin-tal";
+  version = "1.0";
+
+  src = fetchurl {
+    url = "https://www.arin.net/resources/manage/rpki/arin.tal";
+    hash = "sha256-T2weRW/lq0aL6sFJXlfZmh7uqk2fnjRRnq9YhXwhr0g=";
+  };
+
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -D -m 644 $src ${placeholder "out"}/arin.tal
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "ARINs RPKI Trust Anchor Locator";
+    longDescription = ''
+      ARIN's RPKI Trust Anchor Locator (TAL)
+      With downloading this package you aggree to the ARIN RPA
+      https://www.arin.net/resources/manage/rpki/rpa_092622.pdf
+
+      Context: https://mailman.nanog.org/pipermail/nanog/2022-October/220786.html
+    '';
+    homepage = "https://www.openbsd.org/rpki-client/portable.html";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ vidister ];
+    platforms = with platforms; all;
+  };
+}
diff --git a/pkgs/tools/networking/rpki-client/default.nix b/pkgs/tools/networking/rpki-client/default.nix
new file mode 100644
index 000000000000..abedc2db0fd7
--- /dev/null
+++ b/pkgs/tools/networking/rpki-client/default.nix
@@ -0,0 +1,34 @@
+{ lib, stdenv, fetchurl, autoreconfHook, expat, libressl, rsync }:
+
+stdenv.mkDerivation rec {
+  pname = "rpki-client";
+  version = "8.0";
+
+  src = fetchurl {
+    url = "https://cdn.openbsd.org/pub/OpenBSD/${pname}/${pname}-${version}.tar.gz";
+    hash = "sha256-W3EMzuLn6UlYflTa+COBFnEXSlDGcXRuWidq+qDOVb4=";
+  };
+
+  propagatedBuildInputs = [
+    expat
+    libressl
+    rsync
+  ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+  ];
+
+  configureFlags = [
+    "--with-output-dir=/var/lib/rpki-client"
+    "--localstatedir=/var"
+  ];
+
+  meta = with lib; {
+    description = "The OpenBSD RPKI Validator";
+    homepage = "https://www.openbsd.org/rpki-client/portable.html";
+    license = licenses.isc;
+    maintainers = with maintainers; [ vidister ];
+    platforms = with platforms; unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 87352531ddf6..665a3aee1785 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30570,6 +30570,10 @@ with pkgs;
 
   reproc = callPackage ../development/libraries/reproc { };
 
+  rpki-client = callPackage ../tools/networking/rpki-client { };
+
+  rpki-arin-tal = callPackage ../tools/networking/rpki-arin-tal { };
+
   sawfish = callPackage ../applications/window-managers/sawfish { };
 
   sc68 = callPackage ../applications/audio/sc68 { };
