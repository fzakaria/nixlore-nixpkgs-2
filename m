From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/57] nixosTests.hostname: Simplify
Date: Mon, 04 Jul 2022 02:12:46 +0000
Message-ID: <180071.patch.a347688f3905@nixpkgs.nixlore.dev>
In-Reply-To: <180071@nixpkgs.nixlore.dev>
References: <180071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180071/commits/a347688f3905f6abc9f801e148b8016a1983d36f
X-GitHub-Login: andrew-hoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/hostname.nix | 96 ++++++++++++++++++----------------------
 1 file changed, 42 insertions(+), 54 deletions(-)

diff --git a/nixos/tests/hostname.nix b/nixos/tests/hostname.nix
index e0bb5f97ddb5..8c2ae9ae64cd 100644
--- a/nixos/tests/hostname.nix
+++ b/nixos/tests/hostname.nix
@@ -1,78 +1,66 @@
-test@{ config, lib, ... }:
+test@{ config, lib, params, ... }:
 let
   inherit (lib) optionalString mkOption;
-  inherit (config.params) domain fqdn fqdnOrNull;
+  inherit (params) domain;
   hostName = "ahost";
+  fqdnOrNull = if domain == null then null else fqdn;
+  fqdn = hostName + (optionalString (domain != null) ".${domain}");
 
   getStr = str: # maybeString2String
     let res = builtins.tryEval str;
     in if (res.success && res.value != null) then res.value else "null";
+
 in
 {
-
   meta = with lib.maintainers; {
     maintainers = [ primeos blitz ];
   };
 
-  options.params = {
-    domain = mkOption { };
-    fqdn = mkOption { readOnly = true; default = hostName + (optionalString (domain != null) ".${domain}"); };
-    fqdnOrNull = mkOption {
-      readOnly = true;
-      default =
-        if domain == null then null else fqdn;
-    };
-  };
-
-  config = {
-    name = "hostname-${fqdn}";
+  name = "hostname-${fqdn}";
 
-    matrix.domain.value.explicit =
-      { params.domain = "adomain"; };
-    matrix.domain.value.implicit =
-      { params.domain = null; };
+  matrix.domain.value.explicit.params.domain = "adomain";
+  matrix.domain.value.implicit.params.domain = null;
 
-    nodes.machine = { lib, pkgs, ... }: {
-      networking.hostName = hostName;
-      networking.domain = domain;
+  nodes.machine = { lib, pkgs, ... }: {
+    networking.hostName = hostName;
+    networking.domain = domain;
 
-      environment.systemPackages = with pkgs; [
-        inetutils
-      ];
-    };
+    environment.systemPackages = with pkgs; [
+      inetutils
+    ];
+  };
 
-    testScript = { nodes, ... }: ''
-      start_all()
+  testScript = { nodes, ... }: ''
+    start_all()
 
-      machine = ${hostName}
+    machine = ${hostName}
 
-      machine.wait_for_unit("network-online.target")
+    machine.wait_for_unit("network-online.target")
 
-      # Test if NixOS computes the correct FQDN (either a FQDN or an error/null):
-      assert "${getStr nodes.machine.config.networking.fqdn}" == "${getStr fqdnOrNull}"
+    # Test if NixOS computes the correct FQDN (either a FQDN or an error/null):
+    assert "${getStr nodes.machine.config.networking.fqdn}" == "${getStr fqdnOrNull}"
 
-      # The FQDN, domain name, and hostname detection should work as expected:
-      assert "${fqdn}" == machine.succeed("hostname --fqdn").strip()
-      assert "${optionalString (domain != null) domain}" == machine.succeed("dnsdomainname").strip()
-      assert (
-          "${hostName}"
-          == machine.succeed(
-              'hostnamectl status | grep "Static hostname" | cut -d: -f2'
-          ).strip()
-      )
+    # The FQDN, domain name, and hostname detection should work as expected:
+    assert "${fqdn}" == machine.succeed("hostname --fqdn").strip()
+    assert "${optionalString (domain != null) domain}" == machine.succeed("dnsdomainname").strip()
+    assert (
+        "${hostName}"
+        == machine.succeed(
+            'hostnamectl status | grep "Static hostname" | cut -d: -f2'
+        ).strip()
+    )
 
-      # 127.0.0.1 and ::1 should resolve back to "localhost":
-      assert (
-          "localhost" == machine.succeed("getent hosts 127.0.0.1 | awk '{print $2}'").strip()
-      )
-      assert "localhost" == machine.succeed("getent hosts ::1 | awk '{print $2}'").strip()
+    # 127.0.0.1 and ::1 should resolve back to "localhost":
+    assert (
+        "localhost" == machine.succeed("getent hosts 127.0.0.1 | awk '{print $2}'").strip()
+    )
+    assert "localhost" == machine.succeed("getent hosts ::1 | awk '{print $2}'").strip()
 
-      # 127.0.0.2 should resolve back to the FQDN and hostname:
-      fqdn_and_host_name = "${optionalString (domain != null) "${hostName}.${domain} "}${hostName}"
-      assert (
-          fqdn_and_host_name
-          == machine.succeed("getent hosts 127.0.0.2 | awk '{print $2,$3}'").strip()
-      )
-    '';
-  };
+    # 127.0.0.2 should resolve back to the FQDN and hostname:
+    fqdn_and_host_name = "${optionalString (domain != null) "${hostName}.${domain} "}${hostName}"
+    assert (
+        fqdn_and_host_name
+        == machine.succeed("getent hosts 127.0.0.2 | awk '{print $2,$3}'").strip()
+    )
+  '';
 }
