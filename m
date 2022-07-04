From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/57] nixosTests.hostname: Move initialization to all-tests.nix
Date: Mon, 04 Jul 2022 02:12:44 +0000
Message-ID: <180071.patch.1d9ca61b8614@nixpkgs.nixlore.dev>
In-Reply-To: <180071@nixpkgs.nixlore.dev>
References: <180071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180071/commits/1d9ca61b861447d4b615a7d87d7aee959fdede94
X-GitHub-Login: andrew-hoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be possible to do for all tests, so we can
remove boilerplate glue and replace it by modules and
matrix settings.
---
 nixos/tests/all-tests.nix |   4 +-
 nixos/tests/hostname.nix  | 126 ++++++++++++++++++--------------------
 2 files changed, 62 insertions(+), 68 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 671b1a8876a0..27b9e8dc5d4d 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -27,6 +27,8 @@ let
   };
   evalMinimalConfig = module: nixosLib.evalModules { modules = [ module ]; };
 
+  runTest = (import ../lib/testing-python.nix { inherit system pkgs; }).runTest;
+
 in {
   _3proxy = handleTest ./3proxy.nix {};
   acme = handleTest ./acme.nix {};
@@ -222,7 +224,7 @@ in {
   hocker-fetchdocker = handleTest ./hocker-fetchdocker {};
   hockeypuck = handleTest ./hockeypuck.nix { };
   home-assistant = handleTest ./home-assistant.nix {};
-  hostname = handleTest ./hostname.nix {};
+  hostname = runTest ./hostname.nix;
   hound = handleTest ./hound.nix {};
   hub = handleTest ./git/hub.nix {};
   hydra = handleTest ./hydra {};
diff --git a/nixos/tests/hostname.nix b/nixos/tests/hostname.nix
index 52a373136c28..e0bb5f97ddb5 100644
--- a/nixos/tests/hostname.nix
+++ b/nixos/tests/hostname.nix
@@ -1,86 +1,78 @@
-{ system ? builtins.currentSystem
-, config ? { }
-, pkgs ? import ../.. { inherit system config; }
-}:
-
-with import ../lib/testing-python.nix { inherit system pkgs; };
-with pkgs.lib;
+test@{ config, lib, ... }:
 let
+  inherit (lib) optionalString mkOption;
+  inherit (config.params) domain fqdn fqdnOrNull;
+  hostName = "ahost";
+
   getStr = str: # maybeString2String
     let res = builtins.tryEval str;
     in if (res.success && res.value != null) then res.value else "null";
 in
+{
 
-runTest (test@{ config, ... }:
-  let
-    inherit (config.params) domain fqdn fqdnOrNull;
-    hostName = "ahost";
-  in
-  {
-
-    meta = with pkgs.lib.maintainers; {
-      maintainers = [ primeos blitz ];
-    };
+  meta = with lib.maintainers; {
+    maintainers = [ primeos blitz ];
+  };
 
-    options.params = {
-      domain = mkOption { };
-      fqdn = mkOption { readOnly = true; default = hostName + (optionalString (domain != null) ".${domain}"); };
-      fqdnOrNull = mkOption {
-        readOnly = true;
-        default =
-          if domain == null then null else fqdn;
-      };
+  options.params = {
+    domain = mkOption { };
+    fqdn = mkOption { readOnly = true; default = hostName + (optionalString (domain != null) ".${domain}"); };
+    fqdnOrNull = mkOption {
+      readOnly = true;
+      default =
+        if domain == null then null else fqdn;
     };
+  };
 
-    config = {
-      name = "hostname-${fqdn}";
+  config = {
+    name = "hostname-${fqdn}";
 
-      matrix.domain.value.explicit =
-        { params.domain = "adomain"; };
-      matrix.domain.value.implicit =
-        { params.domain = null; };
+    matrix.domain.value.explicit =
+      { params.domain = "adomain"; };
+    matrix.domain.value.implicit =
+      { params.domain = null; };
 
-      nodes.machine = { lib, ... }: {
-        networking.hostName = hostName;
-        networking.domain = domain;
+    nodes.machine = { lib, pkgs, ... }: {
+      networking.hostName = hostName;
+      networking.domain = domain;
 
-        environment.systemPackages = with pkgs; [
-          inetutils
-        ];
-      };
+      environment.systemPackages = with pkgs; [
+        inetutils
+      ];
+    };
 
-      testScript = { nodes, ... }: ''
-        start_all()
+    testScript = { nodes, ... }: ''
+      start_all()
 
-        machine = ${hostName}
+      machine = ${hostName}
 
-        machine.wait_for_unit("network-online.target")
+      machine.wait_for_unit("network-online.target")
 
-        # Test if NixOS computes the correct FQDN (either a FQDN or an error/null):
-        assert "${getStr nodes.machine.config.networking.fqdn}" == "${getStr fqdnOrNull}"
+      # Test if NixOS computes the correct FQDN (either a FQDN or an error/null):
+      assert "${getStr nodes.machine.config.networking.fqdn}" == "${getStr fqdnOrNull}"
 
-        # The FQDN, domain name, and hostname detection should work as expected:
-        assert "${fqdn}" == machine.succeed("hostname --fqdn").strip()
-        assert "${optionalString (domain != null) domain}" == machine.succeed("dnsdomainname").strip()
-        assert (
-            "${hostName}"
-            == machine.succeed(
-                'hostnamectl status | grep "Static hostname" | cut -d: -f2'
-            ).strip()
-        )
+      # The FQDN, domain name, and hostname detection should work as expected:
+      assert "${fqdn}" == machine.succeed("hostname --fqdn").strip()
+      assert "${optionalString (domain != null) domain}" == machine.succeed("dnsdomainname").strip()
+      assert (
+          "${hostName}"
+          == machine.succeed(
+              'hostnamectl status | grep "Static hostname" | cut -d: -f2'
+          ).strip()
+      )
 
-        # 127.0.0.1 and ::1 should resolve back to "localhost":
-        assert (
-            "localhost" == machine.succeed("getent hosts 127.0.0.1 | awk '{print $2}'").strip()
-        )
-        assert "localhost" == machine.succeed("getent hosts ::1 | awk '{print $2}'").strip()
+      # 127.0.0.1 and ::1 should resolve back to "localhost":
+      assert (
+          "localhost" == machine.succeed("getent hosts 127.0.0.1 | awk '{print $2}'").strip()
+      )
+      assert "localhost" == machine.succeed("getent hosts ::1 | awk '{print $2}'").strip()
 
-        # 127.0.0.2 should resolve back to the FQDN and hostname:
-        fqdn_and_host_name = "${optionalString (domain != null) "${hostName}.${domain} "}${hostName}"
-        assert (
-            fqdn_and_host_name
-            == machine.succeed("getent hosts 127.0.0.2 | awk '{print $2,$3}'").strip()
-        )
-      '';
-    };
-  })
+      # 127.0.0.2 should resolve back to the FQDN and hostname:
+      fqdn_and_host_name = "${optionalString (domain != null) "${hostName}.${domain} "}${hostName}"
+      assert (
+          fqdn_and_host_name
+          == machine.succeed("getent hosts 127.0.0.2 | awk '{print $2,$3}'").strip()
+      )
+    '';
+  };
+}
