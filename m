From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests: Resolve use of trivial aliases
Date: Thu, 11 May 2023 13:01:47 +0000
Message-ID: <231287.patch.0af8ef49d019@nixpkgs.nixlore.dev>
In-Reply-To: <231287@nixpkgs.nixlore.dev>
References: <231287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231287/commits/0af8ef49d019dbd7c7daa85a7c3200aa809ba7ce
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/docker-tools.nix       | 2 +-
 nixos/tests/iodine.nix             | 2 +-
 nixos/tests/lvm2/default.nix       | 2 +-
 nixos/tests/memcached.nix          | 2 +-
 nixos/tests/pgjwt.nix              | 8 +++++---
 nixos/tests/powerdns.nix           | 4 ++--
 nixos/tests/systemd-machinectl.nix | 2 +-
 nixos/tests/wireguard/default.nix  | 2 +-
 8 files changed, 13 insertions(+), 11 deletions(-)

diff --git a/nixos/tests/docker-tools.nix b/nixos/tests/docker-tools.nix
index 44b583ebcea5..4fb301cc4061 100644
--- a/nixos/tests/docker-tools.nix
+++ b/nixos/tests/docker-tools.nix
@@ -11,7 +11,7 @@ let
       # Rootfs diffs for layers 1 and 2 are identical (and empty)
       layer1 = pkgs.dockerTools.buildImage {  name = "empty";  };
       layer2 = layer1.overrideAttrs (_: { fromImage = layer1; });
-      repeatedRootfsDiffs = pkgs.runCommandNoCC "image-with-links.tar" {
+      repeatedRootfsDiffs = pkgs.runCommand "image-with-links.tar" {
         nativeBuildInputs = [pkgs.jq];
       } ''
         mkdir contents
diff --git a/nixos/tests/iodine.nix b/nixos/tests/iodine.nix
index 41fb2e7778d4..2b1fa1dcebf5 100644
--- a/nixos/tests/iodine.nix
+++ b/nixos/tests/iodine.nix
@@ -45,7 +45,7 @@ import ./make-test-python.nix (
               "f /root/pw 0666 root root - ${password}"
             ];
             environment.systemPackages = [
-              pkgs.nagiosPluginsOfficial
+              pkgs.monitoring-plugins
             ];
           };
 
diff --git a/nixos/tests/lvm2/default.nix b/nixos/tests/lvm2/default.nix
index 1eb9f572a4d6..65a6935f4d36 100644
--- a/nixos/tests/lvm2/default.nix
+++ b/nixos/tests/lvm2/default.nix
@@ -38,7 +38,7 @@ lib.listToAttrs (
         v' = lib.replaceStrings [ "." ] [ "_" ] version;
       in
       lib.flip lib.mapAttrsToList tests (name: t:
-        lib.nameValuePair "lvm-${name}-linux-${v'}" (lib.optionalAttrs (builtins.elem version (t.kernelFilter kernelVersionsToTest)) (t.test ({ kernelPackages = pkgs."linuxPackages_${v'}"; } // builtins.removeAttrs t [ "test" "kernelFilter" ])))
+        lib.nameValuePair "lvm-${name}-linux-${v'}" (lib.optionalAttrs (builtins.elem version (t.kernelFilter kernelVersionsToTest)) (t.test ({ kernelPackages = pkgs.linuxKernel.packages."linux_${v'}"; } // builtins.removeAttrs t [ "test" "kernelFilter" ])))
       )
     )
   )
diff --git a/nixos/tests/memcached.nix b/nixos/tests/memcached.nix
index 6549995110d7..dab9da1105e7 100644
--- a/nixos/tests/memcached.nix
+++ b/nixos/tests/memcached.nix
@@ -8,7 +8,7 @@ import ./make-test-python.nix ({ pkgs, ... }: {
 
   testScript = let
     testScript = pkgs.writers.writePython3 "test_memcache" {
-      libraries = with pkgs.python3Packages; [ memcached ];
+      libraries = with pkgs.python3Packages; [ python-memcached ];
     } ''
       import memcache
       c = memcache.Client(['localhost:11211'])
diff --git a/nixos/tests/pgjwt.nix b/nixos/tests/pgjwt.nix
index 4793a3e31503..e8f36c987bc8 100644
--- a/nixos/tests/pgjwt.nix
+++ b/nixos/tests/pgjwt.nix
@@ -1,6 +1,8 @@
 import ./make-test-python.nix ({ pkgs, lib, ...}:
-
-with pkgs; {
+let
+  inherit (pkgs.postgresqlPackages) pgjwt pgtap;
+in
+{
   name = "pgjwt";
   meta = with lib.maintainers; {
     maintainers = [ spinus willibutz ];
@@ -18,7 +20,7 @@ with pkgs; {
 
   testScript = { nodes, ... }:
   let
-    sqlSU = "${nodes.master.config.services.postgresql.superUser}";
+    sqlSU = "${nodes.master.services.postgresql.superUser}";
     pgProve = "${pkgs.perlPackages.TAPParserSourceHandlerpgTAP}";
   in
   ''
diff --git a/nixos/tests/powerdns.nix b/nixos/tests/powerdns.nix
index d3708d25f0fb..eb66fb8ed9a7 100644
--- a/nixos/tests/powerdns.nix
+++ b/nixos/tests/powerdns.nix
@@ -24,7 +24,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
     };
 
     environment.systemPackages = with pkgs;
-      [ dnsutils powerdns mariadb ];
+      [ dnsutils pdns mariadb ];
   };
 
   testScript = ''
@@ -37,7 +37,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
     with subtest("Loading the MySQL schema works"):
         server.succeed(
             "sudo -u pdns mysql -u pdns -D powerdns <"
-            "${pkgs.powerdns}/share/doc/pdns/schema.mysql.sql"
+            "${pkgs.pdns}/share/doc/pdns/schema.mysql.sql"
         )
 
     with subtest("PowerDNS server starts"):
diff --git a/nixos/tests/systemd-machinectl.nix b/nixos/tests/systemd-machinectl.nix
index b8ed0c33e8e4..b8d0ee6c2645 100644
--- a/nixos/tests/systemd-machinectl.nix
+++ b/nixos/tests/systemd-machinectl.nix
@@ -18,7 +18,7 @@ import ./make-test-python.nix ({ pkgs, ... }:
     };
 
     containerSystem = (import ../lib/eval-config.nix {
-      inherit (pkgs) system;
+      inherit (pkgs.stdenv.hostPlatform) system;
       modules = [ container ];
     }).config.system.build.toplevel;
 
diff --git a/nixos/tests/wireguard/default.nix b/nixos/tests/wireguard/default.nix
index c30f1b74770b..f82591c11c7d 100644
--- a/nixos/tests/wireguard/default.nix
+++ b/nixos/tests/wireguard/default.nix
@@ -22,7 +22,7 @@ listToAttrs (
       v' = replaceStrings [ "." ] [ "_" ] version;
     in
     flip mapAttrsToList tests (name: test:
-      nameValuePair "wireguard-${name}-linux-${v'}" (test { kernelPackages = pkgs."linuxPackages_${v'}"; })
+      nameValuePair "wireguard-${name}-linux-${v'}" (test { kernelPackages = pkgs.linuxKernel.packages."linux_${v'}"; })
     )
   )
 )
