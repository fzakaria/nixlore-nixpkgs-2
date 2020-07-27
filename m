From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos: hostname tests: test FQDNs in the hostName
Date: Mon, 27 Jul 2020 18:32:22 +0000
Message-ID: <94022.patch.24078cdc76f1@nixpkgs.nixlore.dev>
In-Reply-To: <94022@nixpkgs.nixlore.dev>
References: <94022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94022/commits/24078cdc76f154d898dcc2123d3bd7d1482f58ce
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/hostname.nix | 24 ++++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/nixos/tests/hostname.nix b/nixos/tests/hostname.nix
index 3b87303d73e7..08252f2d6811 100644
--- a/nixos/tests/hostname.nix
+++ b/nixos/tests/hostname.nix
@@ -7,7 +7,7 @@ with import ../lib/testing-python.nix { inherit system pkgs; };
 with pkgs.lib;
 
 let
-  makeHostNameTest = hostName: domain:
+  makeHostNameTest = { hostName, domain, expectedDomain }:
     let
       fqdn = hostName + (optionalString (domain != null) ".${domain}");
     in
@@ -29,13 +29,11 @@ let
         testScript = ''
           start_all()
 
-          machine = ${hostName}
-
           machine.wait_for_unit("network-online.target")
 
           # The FQDN, domain name, and hostname detection should work as expected:
           assert "${fqdn}" == machine.succeed("hostname --fqdn").strip()
-          assert "${optionalString (domain != null) domain}" == machine.succeed("dnsdomainname").strip()
+          assert "${expectedDomain}" == machine.succeed("dnsdomainname").strip()
           assert (
               "${hostName}"
               == machine.succeed(
@@ -60,7 +58,21 @@ let
 
 in
 {
-  noExplicitDomain = makeHostNameTest "ahost" null;
+  fqdnHostname = makeHostNameTest {
+    hostName = "ahost.adomain";
+    domain = null;
+    expectedDomain = "adomain";
+  };
+
+  noExplicitDomain = makeHostNameTest {
+    hostName ="ahost";
+    domain = null;
+    expectedDomain = "";
+  };
 
-  explicitDomain = makeHostNameTest "ahost" "adomain";
+  explicitDomain = makeHostNameTest {
+    hostName ="ahost";
+    domain = "adomain";
+    expectedDomain = "adomain";
+  };
 }
