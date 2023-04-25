From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/tests: extra-python-packages -> nixos-test-driver/extra-python-packages
Date: Tue, 25 Apr 2023 08:52:48 +0000
Message-ID: <228111.patch.3ec3d283c5c2@nixpkgs.nixlore.dev>
In-Reply-To: <228111@nixpkgs.nixlore.dev>
References: <228111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228111/commits/3ec3d283c5c21567b2c1242fc6d3516d4ebb6e5b
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Categorizing the tests for the test driver helps with testing the test driver.
---
 .../developing-the-test-driver.chapter.md           |  2 ++
 nixos/tests/all-tests.nix                           |  9 ++++++++-
 nixos/tests/extra-python-packages.nix               | 13 -------------
 .../nixos-test-driver/extra-python-packages.nix     | 13 +++++++++++++
 4 files changed, 23 insertions(+), 14 deletions(-)
 delete mode 100644 nixos/tests/extra-python-packages.nix
 create mode 100644 nixos/tests/nixos-test-driver/extra-python-packages.nix

diff --git a/nixos/doc/manual/development/developing-the-test-driver.chapter.md b/nixos/doc/manual/development/developing-the-test-driver.chapter.md
index 4b70fe00af47..d64574fa62aa 100644
--- a/nixos/doc/manual/development/developing-the-test-driver.chapter.md
+++ b/nixos/doc/manual/development/developing-the-test-driver.chapter.md
@@ -25,6 +25,8 @@ These include `pkgs.nixosTest`, `testing-python.nix` and `make-test-python.nix`.
 
 ## Testing changes to the test framework {#sec-test-the-test-framework}
 
+We currently have limited unit tests for the framework itself. You may run these with `nix-build -A nixosTests.nixos-test-driver`.
+
 When making significant changes to the test framework, we run the tests on Hydra, to avoid disrupting the larger NixOS project.
 
 For this, we use the `python-test-refactoring` branch in the `NixOS/nixpkgs` repository, and its [corresponding Hydra jobset](https://hydra.nixos.org/jobset/nixos/python-test-refactoring).
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 715fe7e51e0f..9257fc607fc9 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -66,6 +66,14 @@ let
     ;
 
 in {
+
+  # Testing the test driver
+  nixos-test-driver = {
+    extra-python-packages = handleTest ./nixos-test-driver/extra-python-packages.nix {};
+  };
+
+  # NixOS vm tests and non-vm unit tests
+
   _3proxy = runTest ./3proxy.nix;
   aaaaxy = runTest ./aaaaxy.nix;
   acme = runTest ./acme.nix;
@@ -218,7 +226,6 @@ in {
   etcd-cluster = handleTestOn ["x86_64-linux"] ./etcd-cluster.nix {};
   etebase-server = handleTest ./etebase-server.nix {};
   etesync-dav = handleTest ./etesync-dav.nix {};
-  extra-python-packages = handleTest ./extra-python-packages.nix {};
   evcc = handleTest ./evcc.nix {};
   fancontrol = handleTest ./fancontrol.nix {};
   fcitx5 = handleTest ./fcitx5 {};
diff --git a/nixos/tests/extra-python-packages.nix b/nixos/tests/extra-python-packages.nix
deleted file mode 100644
index 7a48077cf98b..000000000000
--- a/nixos/tests/extra-python-packages.nix
+++ /dev/null
@@ -1,13 +0,0 @@
-import ./make-test-python.nix ({ ... }:
-  {
-    name = "extra-python-packages";
-
-    extraPythonPackages = p: [ p.numpy ];
-
-    nodes = { };
-
-    testScript = ''
-      import numpy as np
-      assert str(np.zeros(4) == "array([0., 0., 0., 0.])")
-    '';
-  })
diff --git a/nixos/tests/nixos-test-driver/extra-python-packages.nix b/nixos/tests/nixos-test-driver/extra-python-packages.nix
new file mode 100644
index 000000000000..1146bedd996f
--- /dev/null
+++ b/nixos/tests/nixos-test-driver/extra-python-packages.nix
@@ -0,0 +1,13 @@
+import ../make-test-python.nix ({ ... }:
+  {
+    name = "extra-python-packages";
+
+    extraPythonPackages = p: [ p.numpy ];
+
+    nodes = { };
+
+    testScript = ''
+      import numpy as np
+      assert str(np.zeros(4) == "array([0., 0., 0., 0.])")
+    '';
+  })
