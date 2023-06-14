From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] WIP Add it tests
Date: Wed, 14 Jun 2023 17:49:23 +0000
Message-ID: <237799.patch.35a3ad1a8128@nixpkgs.nixlore.dev>
In-Reply-To: <237799@nixpkgs.nixlore.dev>
References: <237799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237799/commits/35a3ad1a8128b968406f199f0512ea1b38324c7b
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/podman-py.nix                     | 35 +++++++++++++++++++
 .../python-modules/podman/default.nix         |  7 ++--
 3 files changed, 41 insertions(+), 2 deletions(-)
 create mode 100644 nixos/tests/podman-py.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 5e846fc83d1a..8caf9c1b2068 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -607,6 +607,7 @@ in {
   plotinus = handleTest ./plotinus.nix {};
   podgrab = handleTest ./podgrab.nix {};
   podman = handleTestOn ["aarch64-linux" "x86_64-linux"] ./podman/default.nix {};
+  podman-py = handleTest ./podman-py.nix {};
   podman-tls-ghostunnel = handleTestOn ["aarch64-linux" "x86_64-linux"] ./podman/tls-ghostunnel.nix {};
   polaris = handleTest ./polaris.nix {};
   pomerium = handleTestOn ["x86_64-linux"] ./pomerium.nix {};
diff --git a/nixos/tests/podman-py.nix b/nixos/tests/podman-py.nix
new file mode 100644
index 000000000000..3d872f15b04f
--- /dev/null
+++ b/nixos/tests/podman-py.nix
@@ -0,0 +1,35 @@
+import ./make-test-python.nix ({ pkgs, ... }:
+  let
+    pythonWithPackages = pkgs.python3.withPackages (ps:
+      with ps; [
+        pyxdg
+        requests
+        sphinx
+        tomli
+        urllib3
+
+        pytest
+
+        fixtures
+        requests-mock
+      ]);
+
+    alpineImage = pkgs.dockerTools.pullImage {
+      imageName = "quay.io/libpod/alpine";
+      imageDigest = "sha256:fa93b01658e3a5a1686dc3ae55f170d8de487006fb53a28efcd12ab0710a2e5f"; # 3.10.2
+      sha256 = "sha256-ewZ3QgwUwt1CJJeWSvZsGb+xBleFJYcnBG5eUh2rTDY=";
+    };
+  in {
+    name = "podman-py";
+
+    nodes.machine.virtualisation.podman.enable = true;
+
+    testScript = ''
+      machine.wait_for_unit('sockets.target')
+
+      # this image is required for tests
+      machine.execute('${pkgs.podman}/bin/podman load -i ${alpineImage}')
+
+      machine.succeed('${pythonWithPackages}/bin/pytest ${pkgs.python3Packages.podman.src}/podman/tests/integration')
+    '';
+  })
diff --git a/pkgs/development/python-modules/podman/default.nix b/pkgs/development/python-modules/podman/default.nix
index 8f8d45a2fb9d..f539755f7f77 100644
--- a/pkgs/development/python-modules/podman/default.nix
+++ b/pkgs/development/python-modules/podman/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
+, nixosTests
 , fixtures
 , pytestCheckHook
 , pyxdg
@@ -8,7 +9,6 @@
 , requests-mock
 , sphinx
 , tomli
-, tox
 , urllib3
 }:
 
@@ -36,7 +36,6 @@ buildPythonPackage rec {
     fixtures
     pytestCheckHook
     requests-mock
-    tox
   ];
 
   disabledTestPaths = [
@@ -48,6 +47,10 @@ buildPythonPackage rec {
     "podman"
   ];
 
+  passthru.tests = {
+    inherit (nixosTests) podman-py;
+  };
+
   meta = with lib; {
     description = "This python package is a library of bindings to use the RESTful API of Podman";
     homepage = "https://github.com/containers/podman-py";
