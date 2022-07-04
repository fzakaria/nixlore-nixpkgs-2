From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/57] nixosTests.cassandra: Use module based runner
Date: Mon, 04 Jul 2022 02:12:59 +0000
Message-ID: <180071.patch.f605f8a5c7f0@nixpkgs.nixlore.dev>
In-Reply-To: <180071@nixpkgs.nixlore.dev>
References: <180071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180071/commits/f605f8a5c7f0f8a52f838022433d48f3f374e716
X-GitHub-Login: andrew-hoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... and

 - improve passthru.tests.
 - move version matrix into test module
 - remove rec keyword in package
---
 nixos/tests/all-tests.nix                |  5 +----
 nixos/tests/cassandra.nix                | 25 +++++++++++++++++-------
 pkgs/servers/nosql/cassandra/generic.nix | 25 +++++++++++-------------
 3 files changed, 30 insertions(+), 25 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index aa7d8a1d87eb..6a7453a593ff 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -85,10 +85,7 @@ in {
   cage = handleTest ./cage.nix {};
   cagebreak = handleTest ./cagebreak.nix {};
   calibre-web = handleTest ./calibre-web.nix {};
-  cassandra_2_1 = handleTest ./cassandra.nix { testPackage = pkgs.cassandra_2_1; };
-  cassandra_2_2 = handleTest ./cassandra.nix { testPackage = pkgs.cassandra_2_2; };
-  cassandra_3_0 = handleTest ./cassandra.nix { testPackage = pkgs.cassandra_3_0; };
-  cassandra_3_11 = handleTest ./cassandra.nix { testPackage = pkgs.cassandra_3_11; };
+  cassandra = runTest ./cassandra.nix;
   ceph-multi-node = handleTestOn ["x86_64-linux"] ./ceph-multi-node.nix {};
   ceph-single-node = handleTestOn ["x86_64-linux"] ./ceph-single-node.nix {};
   ceph-single-node-bluestore = handleTestOn ["x86_64-linux"] ./ceph-single-node-bluestore.nix {};
diff --git a/nixos/tests/cassandra.nix b/nixos/tests/cassandra.nix
index a19d525c3431..94cfa508c0a0 100644
--- a/nixos/tests/cassandra.nix
+++ b/nixos/tests/cassandra.nix
@@ -1,8 +1,8 @@
-import ./make-test-python.nix ({ pkgs, lib, testPackage ? pkgs.cassandra, ... }:
+{ pkgs, lib, params, ... }:
 let
   clusterName = "NixOS Automated-Test Cluster";
 
-  testRemoteAuth = lib.versionAtLeast testPackage.version "3.11";
+  testRemoteAuth = lib.versionAtLeast params.testPackage.version "3.11";
   jmxRoles = [{ username = "me"; password = "password"; }];
   jmxRolesFile = ./cassandra-jmx-roles;
   jmxAuthArgs = "-u ${(builtins.elemAt jmxRoles 0).username} -pw ${(builtins.elemAt jmxRoles 0).password}";
@@ -26,13 +26,11 @@ let
       listenAddress = ipAddress;
       rpcAddress = ipAddress;
       seedAddresses = [ "192.168.1.1" ];
-      package = testPackage;
       maxHeapSize = "${numMaxHeapSize}M";
       heapNewSize = "100M";
       inherit jmxPort;
     };
   nodeCfg = ipAddress: extra: {pkgs, config, ...}: rec {
-    environment.systemPackages = [ testPackage ];
     networking = {
       firewall.allowedTCPPorts = [ 7000 9042 services.cassandra.jmxPort ];
       useDHCP = false;
@@ -42,13 +40,26 @@ let
     };
     services.cassandra = cassandraCfg ipAddress // extra;
   };
+
 in
 {
-  name = "cassandra-${testPackage.version}";
+  name = "cassandra-${params.testPackage.version}";
   meta = {
     maintainers = with lib.maintainers; [ johnazoidberg ];
   };
 
+  matrix.version.value = {
+    cassandra_2_1 = { params.testPackage = pkgs.cassandra_2_1; };
+    cassandra_2_2 = { params.testPackage = pkgs.cassandra_2_2; };
+    cassandra_3_0 = { params.testPackage = pkgs.cassandra_3_0; };
+    cassandra_3_11 = { params.testPackage = pkgs.cassandra_3_11; };
+  };
+
+  defaults = {
+    services.cassandra.package = params.testPackage;
+    environment.systemPackages = [ params.testPackage ];
+  };
+
   nodes = {
     cass0 = nodeCfg "192.168.1.1" {};
     cass1 = nodeCfg "192.168.1.2" (lib.optionalAttrs testRemoteAuth { inherit jmxRoles; remoteJmx = true; });
@@ -127,6 +138,6 @@ in
   '';
 
   passthru = {
-    inherit testPackage;
+    inherit (params) testPackage;
   };
-})
+}
diff --git a/pkgs/servers/nosql/cassandra/generic.nix b/pkgs/servers/nosql/cassandra/generic.nix
index 6a6aa65395c9..85701ab24f40 100644
--- a/pkgs/servers/nosql/cassandra/generic.nix
+++ b/pkgs/servers/nosql/cassandra/generic.nix
@@ -31,13 +31,13 @@ let
   ];
 in
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "cassandra";
   inherit version;
 
   src = fetchurl {
     inherit sha256;
-    url = "mirror://apache/cassandra/${version}/apache-cassandra-${version}-bin.tar.gz";
+    url = "mirror://apache/cassandra/${finalAttrs.version}/apache-cassandra-${finalAttrs.version}-bin.tar.gz";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -49,15 +49,15 @@ stdenv.mkDerivation rec {
     mv * $out
 
     # Clean up documentation.
-    mkdir -p $out/share/doc/${pname}-${version}
+    mkdir -p $out/share/doc/${finalAttrs.pname}-${finalAttrs.version}
     mv $out/CHANGES.txt \
        $out/LICENSE.txt \
        $out/NEWS.txt \
        $out/NOTICE.txt \
-       $out/share/doc/${pname}-${version}
+       $out/share/doc/${finalAttrs.pname}-${finalAttrs.version}
 
     if [[ -d $out/doc ]]; then
-      mv "$out/doc/"* $out/share/doc/${pname}-${version}
+      mv "$out/doc/"* $out/share/doc/${finalAttrs.pname}-${finalAttrs.version}
       rmdir $out/doc
     fi
 
@@ -104,15 +104,12 @@ stdenv.mkDerivation rec {
   '';
 
   passthru = {
-    tests =
-      let
-        test = nixosTests."cassandra_${generation}";
-      in
-      {
-        nixos =
-          assert test.testPackage.version == version;
-          test;
+    tests = {
+      nixos = nixosTests.cassandra.extend {
+        matrix.version.enable = false;
+        params.testPackage = finalAttrs.finalPackage;
       };
+    };
 
     updateScript = callPackage ./update-script.nix { inherit generation; };
   };
@@ -124,4 +121,4 @@ stdenv.mkDerivation rec {
     license = licenses.asl20;
     maintainers = [ maintainers.roberth ];
   } // extraMeta;
-}
+})
