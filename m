From: "ckie" <git-525ff67@ckie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/adguard-dnsproxy: init
Date: Fri, 07 Jan 2022 03:30:54 +0000
Message-ID: <153799.patch.5f361eda7874@nixpkgs.nixlore.dev>
In-Reply-To: <153799@nixpkgs.nixlore.dev>
References: <153799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153799/commits/5f361eda7874a0a15fdaf398b782d98745e287a2
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This module is somewhat equivalent to the `dnscrypt-proxy2` module, but that
one drops about ~2% of requests which is occasionally noticeable and annoying.
---
 .../from_md/release-notes/rl-2205.section.xml |  8 ++
 .../manual/release-notes/rl-2205.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 .../services/networking/adguard-dnsproxy.nix  | 98 +++++++++++++++++++
 nixos/tests/adguard-dnsproxy/default.nix      | 32 ++++++
 nixos/tests/adguard-dnsproxy/test.zone        | 14 +++
 nixos/tests/all-tests.nix                     |  1 +
 7 files changed, 156 insertions(+)
 create mode 100644 nixos/modules/services/networking/adguard-dnsproxy.nix
 create mode 100644 nixos/tests/adguard-dnsproxy/default.nix
 create mode 100644 nixos/tests/adguard-dnsproxy/test.zone

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
index 1cfef8254891..548cfda4b92a 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
@@ -119,6 +119,14 @@
           <link xlink:href="options.html#opt-services.archisteamfarm.enable">services.archisteamfarm</link>.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          <link xlink:href="https://github.com/AdguardTeam/dnsproxy">dnsproxy</link>,
+          a simple DNS proxy with DoH, DoT, DoQ and DNSCrypt support.
+          Available at
+          <link xlink:href="options.html#opt-services.adguard-dnscrypt.enable">services.adguard-dnscrypt</link>.
+        </para>
+      </listitem>
     </itemizedlist>
   </section>
   <section xml:id="sec-release-22.05-incompatibilities">
diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
index 181630263217..d15c172a3693 100644
--- a/nixos/doc/manual/release-notes/rl-2205.section.md
+++ b/nixos/doc/manual/release-notes/rl-2205.section.md
@@ -37,6 +37,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - [ArchiSteamFarm](https://github.com/JustArchiNET/ArchiSteamFarm), a C# application with primary purpose of idling Steam cards from multiple accounts simultaneously. Available as [services.archisteamfarm](options.html#opt-services.archisteamfarm.enable).
 
+- [dnsproxy](https://github.com/AdguardTeam/dnsproxy), a simple DNS proxy with DoH, DoT, DoQ and DNSCrypt support. Available at [services.adguard-dnscrypt](options.html#opt-services.adguard-dnscrypt.enable).
+
 ## Backward Incompatibilities {#sec-release-22.05-incompatibilities}
 
 - `pkgs.ghc` now refers to `pkgs.targetPackages.haskellPackages.ghc`.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 12def3d0da87..fe021bf5ff0d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -696,6 +696,7 @@
   ./services/network-filesystems/xtreemfs.nix
   ./services/network-filesystems/ceph.nix
   ./services/networking/3proxy.nix
+  ./services/networking/adguard-dnsproxy.nix
   ./services/networking/adguardhome.nix
   ./services/networking/amuled.nix
   ./services/networking/antennas.nix
diff --git a/nixos/modules/services/networking/adguard-dnsproxy.nix b/nixos/modules/services/networking/adguard-dnsproxy.nix
new file mode 100644
index 000000000000..ad9a8b815731
--- /dev/null
+++ b/nixos/modules/services/networking/adguard-dnsproxy.nix
@@ -0,0 +1,98 @@
+{ config, lib, pkgs, ... }:
+with lib;
+
+let cfg = config.services.adguard-dnsproxy;
+
+in {
+  meta.maintainers = with lib.maintainers; [ ckie ];
+  options.services.adguard-dnsproxy = {
+    enable = mkEnableOption
+      "dnsproxy, a simple DNS proxy with DoH, DoT, DoQ and DNSCrypt support.";
+    extraOptions = mkOption {
+      type = types.listOf types.str;
+      default = [ ];
+      description = "Extra arguments to pass to dnsproxy.";
+    };
+    package = mkOption {
+      type = types.package;
+      default = pkgs.dnsproxy;
+      defaultText = literalExpression "pkgs.dnsproxy";
+      description = "The package containing the dnsproxy binary.";
+    };
+    port = mkOption {
+      type = types.nullOr types.port;
+      default = null;
+      description = "An optional port to listen on for raw DNS traffic.";
+    };
+    upstreams = mkOption {
+      type = types.listOf types.str;
+      default = null;
+      description = "Upstream servers to talk with.";
+    };
+    fallbacks = mkOption {
+      type = types.listOf types.str;
+      default = [ "1.1.1.1" "9.9.9.9" "8.8.8.8" ];
+      description =
+        "Fallback upstream servers to talk with, used for bootstrapping the connection to the primary upstreams.";
+    };
+    verbose = mkOption {
+      type = types.bool;
+      default = false;
+      description = "Enable verbose debugging output.";
+    };
+  };
+
+  config = mkIf cfg.enable {
+    services.adguard-dnsproxy.extraOptions = [ ]
+      ++ optional (cfg.port != null) "--port ${toString cfg.port}"
+      ++ map (u: "--upstream ${escapeShellArg u}") cfg.upstreams
+      ++ map (u: "--fallback ${escapeShellArg u}") cfg.fallbacks
+      ++ optional cfg.verbose "--verbose";
+
+    systemd.services.adguard-dnsproxy = {
+      description = "adguard-dnsproxy";
+      wants = [ "network-online.target" "nss-lookup.target" ];
+      before = [ "nss-lookup.target" ];
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        AmbientCapabilities = "CAP_NET_BIND_SERVICE";
+        CacheDirectory = "adguard-dnsproxy";
+        DynamicUser = true;
+        ExecStart = "${cfg.package}/bin/dnsproxy ${
+            concatStringsSep " " cfg.extraOptions
+          }";
+        LockPersonality = true;
+        LogsDirectory = "adguard-dnsproxy";
+        MemoryDenyWriteExecute = true;
+        NoNewPrivileges = true;
+        NonBlocking = true;
+        PrivateDevices = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectSystem = "strict";
+        Restart = "always";
+        RestrictAddressFamilies = [ "AF_INET" "AF_INET6" ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RuntimeDirectory = "adguard-dnsproxy";
+        StateDirectory = "adguard-dnsproxy";
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "@chown"
+          "~@aio"
+          "~@keyring"
+          "~@memlock"
+          "~@resources"
+          "~@setuid"
+          "~@timer"
+        ];
+      };
+    };
+  };
+}
diff --git a/nixos/tests/adguard-dnsproxy/default.nix b/nixos/tests/adguard-dnsproxy/default.nix
new file mode 100644
index 000000000000..f8e9d81fac48
--- /dev/null
+++ b/nixos/tests/adguard-dnsproxy/default.nix
@@ -0,0 +1,32 @@
+import ../make-test-python.nix ({ pkgs, ... }: {
+  name = "adguard-dnsproxy";
+  meta.maintainers = with pkgs.lib.maintainers; [ ckiee ];
+
+  nodes.server = { ... }: {
+    services.adguard-dnsproxy = {
+      enable = true;
+      fallbacks = [];
+      port = 53;
+      upstreams = [ "127.0.0.1:1238" ];
+    };
+
+    services.coredns = {
+      enable = true;
+      config = ''
+        test:1238 {
+          file ${./test.zone}
+        }
+      '';
+    };
+  };
+
+  testScript = ''
+    server.wait_for_unit("adguard-dnsproxy")
+    server.wait_for_open_port("53")
+    server.wait_for_unit("coredns")
+    server.wait_for_open_port("1238")
+    # check reliability
+    for i in range(2000):
+        server.succeed("${pkgs.dig}/bin/dig @127.0.0.1 +tries=1 test.test")
+  '';
+})
diff --git a/nixos/tests/adguard-dnsproxy/test.zone b/nixos/tests/adguard-dnsproxy/test.zone
new file mode 100644
index 000000000000..1cb8db95ba15
--- /dev/null
+++ b/nixos/tests/adguard-dnsproxy/test.zone
@@ -0,0 +1,14 @@
+
+$TTL 60
+
+$ORIGIN test.
+@       IN      SOA     dns.test. example@example.com. (
+                        2022010710 ; serial number YYMMDDNN
+                        28800           ; Refresh
+                        7200            ; Retry
+                        864000          ; Expire
+                        86400           ; Min TTL
+                        )
+
+dns IN A 127.0.0.1
+test IN A 100.64.0.1
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 4f62980e8e91..491e4e7c6147 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -23,6 +23,7 @@ in
 {
   _3proxy = handleTest ./3proxy.nix {};
   acme = handleTest ./acme.nix {};
+  adguard-dnsproxy = handleTest ./adguard-dnsproxy {};
   aesmd = handleTest ./aesmd.nix {};
   agda = handleTest ./agda.nix {};
   airsonic = handleTest ./airsonic.nix {};
