From: "Lucas Savva" <lucas@m1cr0man.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/acme: Add maxConcurrentRenewals option
Date: Tue, 01 Aug 2023 23:51:59 +0000
Message-ID: <246665.patch.c8142a964edc@nixpkgs.nixlore.dev>
In-Reply-To: <246665@nixpkgs.nixlore.dev>
References: <246665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246665/commits/c8142a964edc06bd44de6e0be1b90d2d2c3b658a
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #232505

Implements Systemd After= relations on cert renewal services
to limit the number of renewals that can run at once. Respects
the "account leader" AKA the cert service elected for account
creation. Also added a test case.
---
 .../manual/release-notes/rl-2311.section.md   |  4 ++
 nixos/modules/security/acme/default.nix       | 45 ++++++++++++++++++-
 nixos/tests/acme.nix                          | 41 ++++++++++++++++-
 3 files changed, 87 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index 80b2066582a3..77fb690d1b7c 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -154,6 +154,10 @@ The module update takes care of the new config syntax and the data itself (user
 
 - `boot.initrd.network.udhcp.enable` allows control over dhcp during stage 1 regardless of what `networking.useDHCP` is set to.
 
+- The module `security.acme` has a new option called `maxConcurrencyLimit` which limits the number of concurrent
+certificate renewal processes that will execute during nixos-rebuild, avoiding large spikes in CPU load when adding or
+chaging many certificates at once. The default has been set to 5.
+
 - Suricata was upgraded from 6.0 to 7.0 and no longer considers HTTP/2 support as experimental, see [upstream release notes](https://forum.suricata.io/t/suricata-7-0-0-released/3715) for more details.
 
 ## Nixpkgs internals {#sec-release-23.11-nixpkgs-internals}
diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
index 8aee71c864d0..0c3a233ebe25 100644
--- a/nixos/modules/security/acme/default.nix
+++ b/nixos/modules/security/acme/default.nix
@@ -428,6 +428,34 @@ let
 
   certConfigs = mapAttrs certToConfig cfg.certs;
 
+  accountGroupedCerts = (groupBy (conf: conf.accountHash) (attrValues certConfigs));
+
+  # Concurrency control for renewal services.
+  # L = maxConcurrentRenewals
+  # Every Nth cert is "paired" with an After= condition
+  # with the N+Lth cert in front of it.
+  # If <= N certs are configured, no limiting is applied.
+  # Leader certs for a given account target are excluded from the logic.
+  maxConcurrentRenewals = cfg.maxConcurrentRenewals;
+  certNames = builtins.attrNames certConfigs;
+  certServices = builtins.listToAttrs (
+    imap0 (i: cert: let
+      iPaired = i + maxConcurrentRenewals;
+      pairedCert = builtins.elemAt certNames iPaired;
+      conf = certConfigs."${cert}";
+      # Same logic for leader as in accountTargets definition
+      leader = builtins.head accountGroupedCerts."${conf.accountHash}";
+    in {
+      name = "acme-${cert}";
+      value = mkMerge [
+        conf.renewService
+        (optionalAttrs (iPaired < numCerts && leader.cert != cert) {
+          after = [ "acme-${pairedCert}.service" ];
+        })
+      ];
+    }) certNames
+  );
+
   # These options can be specified within
   # security.acme.defaults or security.acme.certs.<name>
   inheritableModule = isDefaults: { config, ... }: let
@@ -721,6 +749,19 @@ in {
         '';
       };
 
+      maxConcurrentRenewals = mkOption {
+        type = types.int;
+        default = 5;
+        description = lib.mdDoc ''
+          The maximum number of certificate renewals to run in parallel.
+          This is achieved by chaining the services together with Systemd unit
+          After= dependencies, meaning it only affects renewal when they are queued
+          together, such as when rebuilding the system configuration.
+          Decrease this number if you experience high CPU load during nixos-rebuild.
+          Increase this number if system resources permit it for faster nixos-rebuild.
+        '';
+      };
+
       defaults = mkOption {
         type = types.submodule (inheritableModule true);
         description = lib.mdDoc ''
@@ -877,7 +918,7 @@ in {
 
       systemd.services = {
         "acme-fixperms" = userMigrationService;
-      } // (mapAttrs' (cert: conf: nameValuePair "acme-${cert}" conf.renewService) certConfigs)
+      } // certServices
         // (optionalAttrs (cfg.preliminarySelfsigned) ({
         "acme-selfsigned-ca" = selfsignCAService;
       } // (mapAttrs' (cert: conf: nameValuePair "acme-selfsigned-${cert}" conf.selfsignService) certConfigs)));
@@ -909,7 +950,7 @@ in {
           before = dependantServices;
           requires = [ leader ];
           after = [ leader ];
-        }) (groupBy (conf: conf.accountHash) (attrValues certConfigs));
+        }) accountGroupedCerts;
       in finishedTargets // accountTargets;
     })
   ];
diff --git a/nixos/tests/acme.nix b/nixos/tests/acme.nix
index 4d220b9747aa..b9d5a2454128 100644
--- a/nixos/tests/acme.nix
+++ b/nixos/tests/acme.nix
@@ -266,6 +266,36 @@ in {
           }
         ];
 
+        concurrency-limit.configuration = { pkgs, ... }: lib.mkMerge [
+          webserverBasicConfig
+          {
+            security.acme.maxConcurrentRenewals = 1;
+
+            services.nginx.virtualHosts = {
+              # To trigger renew on a.example.test...
+              "a.example.test".serverAliases = [ "e.example.test" ];
+              "f.example.test" = vhostBase // {
+                enableACME = true;
+              };
+              "g.example.test" = vhostBase // {
+                enableACME = true;
+              };
+            };
+
+            systemd.services = {
+              "acme-a.example.test".serviceConfig.ExecStartPre = "+" + (pkgs.writeShellScript "test-a" ''
+                test "$(systemctl is-active acme-{f,g}.example.test.service | grep activating | wc -l)" -le 0
+              '');
+              "acme-f.example.test".serviceConfig.ExecStartPre = "+" + (pkgs.writeShellScript "test-f" ''
+                test "$(systemctl is-active acme-{a,g}.example.test.service | grep activating | wc -l)" -le 0
+              '');
+              "acme-g.example.test".serviceConfig.ExecStartPre = "+" + (pkgs.writeShellScript "test-g" ''
+                test "$(systemctl is-active acme-{a,f}.example.test.service | grep activating | wc -l)" -le 0
+              '');
+            };
+          }
+        ];
+
         # Test lego internal server (listenHTTP option)
         # Also tests useRoot option
         lego-server.configuration = { ... }: {
@@ -297,7 +327,7 @@ in {
 
           services.caddy = {
             enable = true;
-            virtualHosts."a.exmaple.test" = {
+            virtualHosts."a.example.test" = {
               useACMEHost = "example.test";
               extraConfig = ''
                 root * ${documentRoot}
@@ -591,6 +621,15 @@ in {
           webserver.wait_for_unit("nginx.service")
           check_connection(client, "slow.example.test")
 
+      with subtest("Can limit concurrency on system rebuild"):
+          switch_to(webserver, "concurrency-limit")
+          webserver.wait_for_unit("acme-finished-a.example.test.target")
+          webserver.wait_for_unit("acme-finished-f.example.test.target")
+          webserver.wait_for_unit("acme-finished-g.example.test.target")
+          check_connection(client, "a.example.test")
+          check_connection(client, "f.example.test")
+          check_connection(client, "g.example.test")
+
       with subtest("Works with caddy"):
           switch_to(webserver, "caddy")
           webserver.wait_for_unit("acme-finished-example.test.target")
