From: "Madoura" <madouura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.hipcub: init
Date: Sun, 23 Oct 2022 08:16:54 +0000
Message-ID: <197342.patch.6253a1ef8554@nixpkgs.nixlore.dev>
In-Reply-To: <197342@nixpkgs.nixlore.dev>
References: <197342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197342/commits/6253a1ef8554b6cd508f47ed4b4cc85d0026b28e
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/hipcub.nix                        | 18 ++++++++++++++++++
 pkgs/development/libraries/hipcub/default.nix |  5 +++++
 3 files changed, 24 insertions(+)
 create mode 100644 nixos/tests/hipcub.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index a3253339c035..df04fdd78326 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -256,6 +256,7 @@ in {
   hbase3 = handleTest ./hbase.nix { package=pkgs.hbase3; };
   hedgedoc = handleTest ./hedgedoc.nix {};
   herbstluftwm = handleTest ./herbstluftwm.nix {};
+  hipcub = handleTest ./hipcub.nix {};
   installed-tests = pkgs.recurseIntoAttrs (handleTest ./installed-tests {});
   invidious = handleTest ./invidious.nix {};
   oci-containers = handleTestOn ["aarch64-linux" "x86_64-linux"] ./oci-containers.nix {};
diff --git a/nixos/tests/hipcub.nix b/nixos/tests/hipcub.nix
new file mode 100644
index 000000000000..2c9709165504
--- /dev/null
+++ b/nixos/tests/hipcub.nix
@@ -0,0 +1,18 @@
+import ./make-test-python.nix ({ lib, pkgs, ... }:
+
+with lib;
+
+{
+  name = "hipcub";
+  meta.maintainers = with maintainers; [ Madouura ];
+  nodes.machine = { };
+
+  # This will likely always fail due to this being a virtual machine with no gpu
+  testScript = ''
+    machine.wait_for_unit("default.target")
+    machine.succeed("find ${(pkgs.hipcub.override { buildTests = true; }).test}/bin -maxdepth 1 -type f -executable -name 'test_*' > tests")
+
+    # We can do this directly with find, but can't get the command to fail
+    machine.succeed("for test in $(cat tests); do $test; done")
+  '';
+})
diff --git a/pkgs/development/libraries/hipcub/default.nix b/pkgs/development/libraries/hipcub/default.nix
index facb890a3eb7..76801e34470c 100644
--- a/pkgs/development/libraries/hipcub/default.nix
+++ b/pkgs/development/libraries/hipcub/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, nixosTests
 , cmake
 , rocm-cmake
 , rocm-runtime
@@ -79,6 +80,10 @@ stdenv.mkDerivation rec {
     rmdir $out/bin
   '';
 
+  passthru.tests = {
+    smoke-test = nixosTests.hipcub;
+  };
+
   meta = with lib; {
     description = "Thin wrapper library on top of rocPRIM or CUB";
     homepage = "https://github.com/ROCmSoftwarePlatform/hipCUB";
