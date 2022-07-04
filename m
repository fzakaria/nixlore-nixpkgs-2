From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/57] nixosTests.hostname: Convert to module and plug into the matrix
Date: Mon, 04 Jul 2022 02:12:42 +0000
Message-ID: <180071.patch.7ce0929e2f4b@nixpkgs.nixlore.dev>
In-Reply-To: <180071@nixpkgs.nixlore.dev>
References: <180071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180071/commits/7ce0929e2f4b6e8fef037c2355db65d001224d84
X-GitHub-Login: andrew-hoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/hostname.nix | 126 ++++++++++++++++++++++-----------------
 1 file changed, 70 insertions(+), 56 deletions(-)

diff --git a/nixos/tests/hostname.nix b/nixos/tests/hostname.nix
index 1de8f19267af..52a373136c28 100644
--- a/nixos/tests/hostname.nix
+++ b/nixos/tests/hostname.nix
@@ -1,72 +1,86 @@
-{ system ? builtins.currentSystem,
-  config ? {},
-  pkgs ? import ../.. { inherit system config; }
+{ system ? builtins.currentSystem
+, config ? { }
+, pkgs ? import ../.. { inherit system config; }
 }:
 
 with import ../lib/testing-python.nix { inherit system pkgs; };
 with pkgs.lib;
-
 let
-  makeHostNameTest = hostName: domain: fqdnOrNull:
-    let
-      fqdn = hostName + (optionalString (domain != null) ".${domain}");
-      getStr = str: # maybeString2String
-        let res = builtins.tryEval str;
-        in if (res.success && res.value != null) then res.value else "null";
-    in
-      makeTest {
-        name = "hostname-${fqdn}";
-        meta = with pkgs.lib.maintainers; {
-          maintainers = [ primeos blitz ];
-        };
+  getStr = str: # maybeString2String
+    let res = builtins.tryEval str;
+    in if (res.success && res.value != null) then res.value else "null";
+in
 
-        nodes.machine = { lib, ... }: {
-          networking.hostName = hostName;
-          networking.domain = domain;
+runTest (test@{ config, ... }:
+  let
+    inherit (config.params) domain fqdn fqdnOrNull;
+    hostName = "ahost";
+  in
+  {
 
-          environment.systemPackages = with pkgs; [
-            inetutils
-          ];
-        };
+    meta = with pkgs.lib.maintainers; {
+      maintainers = [ primeos blitz ];
+    };
 
-        testScript = { nodes, ... }: ''
-          start_all()
+    options.params = {
+      domain = mkOption { };
+      fqdn = mkOption { readOnly = true; default = hostName + (optionalString (domain != null) ".${domain}"); };
+      fqdnOrNull = mkOption {
+        readOnly = true;
+        default =
+          if domain == null then null else fqdn;
+      };
+    };
 
-          machine = ${hostName}
+    config = {
+      name = "hostname-${fqdn}";
 
-          machine.wait_for_unit("network-online.target")
+      matrix.domain.value.explicit =
+        { params.domain = "adomain"; };
+      matrix.domain.value.implicit =
+        { params.domain = null; };
 
-          # Test if NixOS computes the correct FQDN (either a FQDN or an error/null):
-          assert "${getStr nodes.machine.config.networking.fqdn}" == "${getStr fqdnOrNull}"
+      nodes.machine = { lib, ... }: {
+        networking.hostName = hostName;
+        networking.domain = domain;
 
-          # The FQDN, domain name, and hostname detection should work as expected:
-          assert "${fqdn}" == machine.succeed("hostname --fqdn").strip()
-          assert "${optionalString (domain != null) domain}" == machine.succeed("dnsdomainname").strip()
-          assert (
-              "${hostName}"
-              == machine.succeed(
-                  'hostnamectl status | grep "Static hostname" | cut -d: -f2'
-              ).strip()
-          )
+        environment.systemPackages = with pkgs; [
+          inetutils
+        ];
+      };
 
-          # 127.0.0.1 and ::1 should resolve back to "localhost":
-          assert (
-              "localhost" == machine.succeed("getent hosts 127.0.0.1 | awk '{print $2}'").strip()
-          )
-          assert "localhost" == machine.succeed("getent hosts ::1 | awk '{print $2}'").strip()
+      testScript = { nodes, ... }: ''
+        start_all()
 
-          # 127.0.0.2 should resolve back to the FQDN and hostname:
-          fqdn_and_host_name = "${optionalString (domain != null) "${hostName}.${domain} "}${hostName}"
-          assert (
-              fqdn_and_host_name
-              == machine.succeed("getent hosts 127.0.0.2 | awk '{print $2,$3}'").strip()
-          )
-        '';
-      };
+        machine = ${hostName}
 
-in
-{
-  noExplicitDomain = makeHostNameTest "ahost" null null;
+        machine.wait_for_unit("network-online.target")
+
+        # Test if NixOS computes the correct FQDN (either a FQDN or an error/null):
+        assert "${getStr nodes.machine.config.networking.fqdn}" == "${getStr fqdnOrNull}"
+
+        # The FQDN, domain name, and hostname detection should work as expected:
+        assert "${fqdn}" == machine.succeed("hostname --fqdn").strip()
+        assert "${optionalString (domain != null) domain}" == machine.succeed("dnsdomainname").strip()
+        assert (
+            "${hostName}"
+            == machine.succeed(
+                'hostnamectl status | grep "Static hostname" | cut -d: -f2'
+            ).strip()
+        )
+
+        # 127.0.0.1 and ::1 should resolve back to "localhost":
+        assert (
+            "localhost" == machine.succeed("getent hosts 127.0.0.1 | awk '{print $2}'").strip()
+        )
+        assert "localhost" == machine.succeed("getent hosts ::1 | awk '{print $2}'").strip()
 
-  explicitDomain = makeHostNameTest "ahost" "adomain" "ahost.adomain";
-}
+        # 127.0.0.2 should resolve back to the FQDN and hostname:
+        fqdn_and_host_name = "${optionalString (domain != null) "${hostName}.${domain} "}${hostName}"
+        assert (
+            fqdn_and_host_name
+            == machine.succeed("getent hosts 127.0.0.2 | awk '{print $2,$3}'").strip()
+        )
+      '';
+    };
+  })
