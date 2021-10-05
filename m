From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 72/79] nixos/tests: default.nix for containers-next
Date: Tue, 05 Oct 2021 19:47:37 +0000
Message-ID: <140669.patch.ddd47d641e64@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/ddd47d641e64a178b10b80e985e91bafaa2f8bd8
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 jobset.nix                              | 10 +++++-----
 nixos/tests/all-tests.nix               |  7 +------
 nixos/tests/containers-next/default.nix | 13 +++++++++++++
 3 files changed, 19 insertions(+), 11 deletions(-)
 create mode 100644 nixos/tests/containers-next/default.nix

diff --git a/jobset.nix b/jobset.nix
index e9b99a75a504..ae385119c1e4 100644
--- a/jobset.nix
+++ b/jobset.nix
@@ -10,10 +10,10 @@ in
 
 {
   container-tests = {
-    general = release.tests.containers-next;
-    migration = release.tests.containers-next-migration;
-    activation = release.tests.containers-next-config-activation;
-    imperative = release.tests.containers-next-imperative;
-    wireguard = release.tests.containers-next-wireguard;
+    general = release.tests.containers-next.basic;
+    migration = release.tests.containers-next.migration;
+    activation = release.tests.containers-next.config-activation;
+    imperative = release.tests.containers-next.imperative;
+    wireguard = release.tests.containers-next.wireguard;
   };
 }
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index c34fa238d06f..f386233ce3fd 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -144,12 +144,7 @@ in {
   collectd = handleTest ./collectd.nix {};
   connman = handleTest ./connman.nix {};
   consul = handleTest ./consul.nix {};
-  containers-next = handleTest ./containers-next/basic.nix {};
-  containers-next-imperative = handleTest ./containers-next/imperative.nix {};
-  containers-next-macvlan = handleTest ./containers-next/macvlan.nix {};
-  containers-next-migration = handleTest ./containers-next/migration.nix {};
-  containers-next-config-activation = handleTest ./containers-next/config-activation.nix {};
-  containers-next-wireguard = handleTest ./containers-next/wireguard.nix {};
+  containers-next = handleTest ./containers-next {};
   containers-bridge = handleTest ./containers-bridge.nix {};
   containers-custom-pkgs.nix = handleTest ./containers-custom-pkgs.nix {};
   containers-ephemeral = handleTest ./containers-ephemeral.nix {};
diff --git a/nixos/tests/containers-next/default.nix b/nixos/tests/containers-next/default.nix
new file mode 100644
index 000000000000..985f6de5b4db
--- /dev/null
+++ b/nixos/tests/containers-next/default.nix
@@ -0,0 +1,13 @@
+{ system ? builtins.currentSystem
+, config ? { }
+, pkgs ? import ../../.. { inherit system config; }
+}:
+
+{
+  basic = import ./basic.nix { inherit system pkgs; };
+  config-activation = import ./config-activation.nix { inherit system pkgs; };
+  imperative = import ./imperative.nix { inherit system pkgs; };
+  macvlan = import ./macvlan.nix { inherit system pkgs; };
+  migration = import ./migration.nix { inherit system pkgs; };
+  wireguard = import ./wireguard.nix { inherit system pkgs; };
+}
