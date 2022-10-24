From: "Madoura" <madouura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.hipsparse: init
Date: Mon, 24 Oct 2022 05:24:43 +0000
Message-ID: <197487.patch.0b45a8f1fb9b@nixpkgs.nixlore.dev>
In-Reply-To: <197487@nixpkgs.nixlore.dev>
References: <197487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197487/commits/0b45a8f1fb9b63905d76e9f2edcdbbd21dd47b8c
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                        |  1 +
 nixos/tests/hipsparse.nix                        | 15 +++++++++++++++
 pkgs/development/libraries/hipsparse/default.nix |  5 +++++
 3 files changed, 21 insertions(+)
 create mode 100644 nixos/tests/hipsparse.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index a3253339c035..24e486c55caf 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -256,6 +256,7 @@ in {
   hbase3 = handleTest ./hbase.nix { package=pkgs.hbase3; };
   hedgedoc = handleTest ./hedgedoc.nix {};
   herbstluftwm = handleTest ./herbstluftwm.nix {};
+  hipsparse = handleTest ./hipsparse.nix {};
   installed-tests = pkgs.recurseIntoAttrs (handleTest ./installed-tests {});
   invidious = handleTest ./invidious.nix {};
   oci-containers = handleTestOn ["aarch64-linux" "x86_64-linux"] ./oci-containers.nix {};
diff --git a/nixos/tests/hipsparse.nix b/nixos/tests/hipsparse.nix
new file mode 100644
index 000000000000..6a5beff19fa9
--- /dev/null
+++ b/nixos/tests/hipsparse.nix
@@ -0,0 +1,15 @@
+import ./make-test-python.nix ({ lib, pkgs, ... }:
+
+with lib;
+
+{
+  name = "hipsparse";
+  meta.maintainers = with maintainers; [ Madouura ];
+  nodes.machine = { };
+
+  # This will likely always fail due to this being a virtual machine with no gpu
+  testScript = ''
+    machine.wait_for_unit("default.target")
+    machine.succeed("${(pkgs.hipsparse.override { buildTests = true; }).test}/bin/hipsparse-test ")
+  '';
+})
diff --git a/pkgs/development/libraries/hipsparse/default.nix b/pkgs/development/libraries/hipsparse/default.nix
index cf3fab40cef8..4170a0d47ad8 100644
--- a/pkgs/development/libraries/hipsparse/default.nix
+++ b/pkgs/development/libraries/hipsparse/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, nixosTests
 , cmake
 , rocm-cmake
 , rocm-runtime
@@ -122,6 +123,10 @@ in stdenv.mkDerivation rec {
     rmdir $out/bin
   '';
 
+  passthru.tests = {
+    smoke-test = nixosTests.hipsparse;
+  };
+
   meta = with lib; {
     description = "ROCm SPARSE marshalling library";
     homepage = "https://github.com/ROCmSoftwarePlatform/hipSPARSE";
