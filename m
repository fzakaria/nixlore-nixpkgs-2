From: "Charles Duffy" <charles@dyfis.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cockroachdb: Add a single-node option, and test for same
Date: Fri, 13 May 2022 20:30:21 +0000
Message-ID: <172923.patch.1704d2feedc5@nixpkgs.nixlore.dev>
In-Reply-To: <172923@nixpkgs.nixlore.dev>
References: <172923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172923/commits/1704d2feedc5da9b521edfd1e26446544cfd8d14
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/databases/cockroachdb.nix        |  8 ++++-
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/cockroachdb-single-node.nix       | 35 +++++++++++++++++++
 pkgs/servers/sql/cockroachdb/default.nix      |  6 +++-
 4 files changed, 48 insertions(+), 2 deletions(-)
 create mode 100644 nixos/tests/cockroachdb-single-node.nix

diff --git a/nixos/modules/services/databases/cockroachdb.nix b/nixos/modules/services/databases/cockroachdb.nix
index 9a7aebe4f6ae..c6cc89458b1a 100644
--- a/nixos/modules/services/databases/cockroachdb.nix
+++ b/nixos/modules/services/databases/cockroachdb.nix
@@ -10,7 +10,7 @@ let
     ([
       # Basic startup
       "${crdb}/bin/cockroach"
-      "start"
+      (if cfg.singleNode then "start-single-node" else "start")
       "--logtostderr"
       "--store=/var/lib/cockroachdb"
 
@@ -83,6 +83,12 @@ in
         description = "The addresses for connecting the node to a cluster.";
       };
 
+      singleNode = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Run in single-node mode rather than as a cluster member";
+      };
+
       insecure = mkOption {
         type = types.bool;
         default = false;
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e86dda9cb3d2..13b48d9595e2 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -85,6 +85,7 @@ in
   cloud-init = handleTest ./cloud-init.nix {};
   cntr = handleTest ./cntr.nix {};
   cockroachdb = handleTestOn ["x86_64-linux"] ./cockroachdb.nix {};
+  cockroachdb-single-node = handleTest ./cockroachdb-single-node.nix {};
   collectd = handleTest ./collectd.nix {};
   consul = handleTest ./consul.nix {};
   containers-bridge = handleTest ./containers-bridge.nix {};
diff --git a/nixos/tests/cockroachdb-single-node.nix b/nixos/tests/cockroachdb-single-node.nix
new file mode 100644
index 000000000000..8fb32ffc9fd8
--- /dev/null
+++ b/nixos/tests/cockroachdb-single-node.nix
@@ -0,0 +1,35 @@
+# Unlike the cockroachdb test, which spins up a proper cluster (and strictly
+# requires kvm), this test runs cockroachdb in single-user mode.
+#
+# Testing that cockroachdb can run in single-user mode ensures that folks can
+# test applications that depend on it, even though it's not a substitute for a
+# full clustered test.
+
+import ./make-test-python.nix ({ pkgs, ...} : {
+  name = "cockroachdb";
+  nodes = {
+    machine = {
+      # cockroach is under a license that restricts ability to host the database as a service.
+      nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (pkgs.lib.getName pkg) [ "cockroach" ];
+
+      # Bank/TPC-C benchmarks take some memory to complete
+      virtualisation.memorySize = 2048;
+
+      services.cockroachdb.enable = true;
+      services.cockroachdb.insecure = true;
+      services.cockroachdb.openPorts = true;
+      services.cockroachdb.singleNode = true;
+      services.cockroachdb.locality = "system=sol,planet=earth";
+    };
+  };
+
+  testScript = ''
+    machine.start()
+    machine.wait_for_unit("cockroachdb")
+    machine.succeed(
+        "cockroach sql --host=127.0.0.1 --insecure -e 'SHOW ALL CLUSTER SETTINGS' 2>&1",
+        "cockroach workload init bank 'postgresql://root@127.0.0.1:26257?sslmode=disable'",
+        "cockroach workload run bank --duration=1m 'postgresql://root@127.0.0.1:26257?sslmode=disable'",
+    )
+  '';
+})
diff --git a/pkgs/servers/sql/cockroachdb/default.nix b/pkgs/servers/sql/cockroachdb/default.nix
index 2026ad05f3ff..aadf08548a44 100644
--- a/pkgs/servers/sql/cockroachdb/default.nix
+++ b/pkgs/servers/sql/cockroachdb/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, buildGoPackage, fetchurl
 , cmake, xz, which, autoconf
 , ncurses6, libedit, libunwind
-, installShellFiles
+, installShellFiles, nixosTests
 , removeReferencesTo, go
 }:
 
@@ -60,6 +60,10 @@ buildGoPackage rec {
     find $out -type f -exec ${removeReferencesTo}/bin/remove-references-to -t ${go} '{}' +
   '';
 
+  passthru.tests = {
+    inherit (nixosTests) cockroachdb-single-node;
+  };
+
   meta = with lib; {
     homepage    = "https://www.cockroachlabs.com";
     description = "A scalable, survivable, strongly-consistent SQL database";
