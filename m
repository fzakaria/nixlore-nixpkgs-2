From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/57] nixosTests.oci-container: Use module system-based runner
Date: Mon, 04 Jul 2022 02:12:48 +0000
Message-ID: <180071.patch.b52ae295386a@nixpkgs.nixlore.dev>
In-Reply-To: <180071@nixpkgs.nixlore.dev>
References: <180071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180071/commits/b52ae295386a893b1d66019001bcdb7dabc63bcf
X-GitHub-Login: andrew-hoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release-combined.nix     |  2 +-
 nixos/tests/all-tests.nix      |  2 +-
 nixos/tests/oci-containers.nix | 60 ++++++++++++++--------------------
 3 files changed, 27 insertions(+), 37 deletions(-)

diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index 7f81ca1c69b8..12d8822b2314 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -132,7 +132,7 @@ in rec {
         # fails with kernel >= 5.15 https://github.com/NixOS/nixpkgs/pull/152505#issuecomment-1005049314
         #(onFullSupported "nixos.tests.nfs3.simple")
         (onFullSupported "nixos.tests.nfs4.simple")
-        (onSystems ["x86_64-linux"] "nixos.tests.oci-containers.podman")
+        (onSystems ["x86_64-linux"] "nixos.tests.oci-containers.backend-podman")
         (onFullSupported "nixos.tests.openssh")
         (onFullSupported "nixos.tests.pantheon")
         (onFullSupported "nixos.tests.php.fpm")
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 9cbf05e75647..1a5c4637b184 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -226,7 +226,7 @@ in {
   herbstluftwm = handleTest ./herbstluftwm.nix {};
   installed-tests = pkgs.recurseIntoAttrs (handleTest ./installed-tests {});
   invidious = handleTest ./invidious.nix {};
-  oci-containers = handleTestOn ["x86_64-linux"] ./oci-containers.nix {};
+  oci-containers = runTestOn ["x86_64-linux"] ./oci-containers.nix;
   odoo = handleTest ./odoo.nix {};
   # 9pnet_virtio used to mount /nix partition doesn't support
   # hibernation. This test happens to work on x86_64-linux but
diff --git a/nixos/tests/oci-containers.nix b/nixos/tests/oci-containers.nix
index 68077e3540a5..81c9ef8312ba 100644
--- a/nixos/tests/oci-containers.nix
+++ b/nixos/tests/oci-containers.nix
@@ -1,43 +1,33 @@
-{ system ? builtins.currentSystem
-, config ? {}
-, pkgs ? import ../.. { inherit system config; }
-, lib ? pkgs.lib
-}:
-
-let
+{ config, lib, params, ... }:
+let inherit (params) backend;
+in
+{
+  name = "oci-containers-${backend}";
 
-  inherit (import ../lib/testing-python.nix { inherit system pkgs; }) makeTest;
+  meta = {
+    maintainers = with lib.maintainers; [ adisbladis benley ] ++ lib.teams.serokell.members;
+  };
 
-  mkOCITest = backend: makeTest {
-    name = "oci-containers-${backend}";
+  matrix.backend.value.docker.params.backend = "docker";
+  matrix.backend.value.podman.params.backend = "podman";
 
-    meta = {
-      maintainers = with lib.maintainers; [ adisbladis benley ] ++ lib.teams.serokell.members;
-    };
-
-    nodes = {
-      ${backend} = { pkgs, ... }: {
-        virtualisation.oci-containers = {
-          inherit backend;
-          containers.nginx = {
-            image = "nginx-container";
-            imageFile = pkgs.dockerTools.examples.nginx;
-            ports = ["8181:80"];
-          };
+  nodes = {
+    ${backend} = { pkgs, ... }: {
+      virtualisation.oci-containers = {
+        inherit backend;
+        containers.nginx = {
+          image = "nginx-container";
+          imageFile = pkgs.dockerTools.examples.nginx;
+          ports = [ "8181:80" ];
         };
       };
     };
-
-    testScript = ''
-      start_all()
-      ${backend}.wait_for_unit("${backend}-nginx.service")
-      ${backend}.wait_for_open_port(8181)
-      ${backend}.wait_until_succeeds("curl -f http://localhost:8181 | grep Hello")
-    '';
   };
 
-in
-lib.foldl' (attrs: backend: attrs // { ${backend} = mkOCITest backend; }) {} [
-  "docker"
-  "podman"
-]
+  testScript = ''
+    start_all()
+    ${backend}.wait_for_unit("${backend}-nginx.service")
+    ${backend}.wait_for_open_port(8181)
+    ${backend}.wait_until_succeeds("curl -f http://localhost:8181 | grep Hello")
+  '';
+}
