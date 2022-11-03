From: "Madoura" <madouura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.miopengemm: init
Date: Thu, 03 Nov 2022 08:40:22 +0000
Message-ID: <199312.patch.2499cac8e0ba@nixpkgs.nixlore.dev>
In-Reply-To: <199312@nixpkgs.nixlore.dev>
References: <199312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199312/commits/2499cac8e0bad0c6be1e8cb08ca12edae45e5a24
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                      |  1 +
 nixos/tests/miopengemm.nix                     | 18 ++++++++++++++++++
 .../libraries/miopengemm/default.nix           |  5 +++++
 3 files changed, 24 insertions(+)
 create mode 100644 nixos/tests/miopengemm.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index a3253339c035..23d2b3baba8e 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -377,6 +377,7 @@ in {
   minidlna = handleTest ./minidlna.nix {};
   miniflux = handleTest ./miniflux.nix {};
   minio = handleTest ./minio.nix {};
+  miopengemm = handleTest ./miopengemm.nix {};
   misc = handleTest ./misc.nix {};
   mjolnir = handleTest ./matrix/mjolnir.nix {};
   mod_perl = handleTest ./mod_perl.nix {};
diff --git a/nixos/tests/miopengemm.nix b/nixos/tests/miopengemm.nix
new file mode 100644
index 000000000000..3ed2068aa768
--- /dev/null
+++ b/nixos/tests/miopengemm.nix
@@ -0,0 +1,18 @@
+import ./make-test-python.nix ({ lib, pkgs, ... }:
+
+with lib;
+
+{
+  name = "miopengemm";
+  meta.maintainers = with maintainers; [ Madouura ];
+  nodes.machine = { };
+
+  # This will likely always fail due to this being a virtual machine with no gpu
+  testScript = ''
+    machine.wait_for_unit("default.target")
+    machine.succeed("find ${(pkgs.miopengemm.override { buildTests = true; }).test}/bin -maxdepth 1 -type f -executable > tests")
+
+    # We can do this directly with find, but can't get the command to fail
+    machine.succeed("for test in $(cat tests); do $test; done")
+  '';
+})
diff --git a/pkgs/development/libraries/miopengemm/default.nix b/pkgs/development/libraries/miopengemm/default.nix
index 9330530389e9..f518d3b4aba7 100644
--- a/pkgs/development/libraries/miopengemm/default.nix
+++ b/pkgs/development/libraries/miopengemm/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, nixosTests
 , cmake
 , rocm-cmake
 , rocm-opencl-runtime
@@ -119,6 +120,10 @@ in stdenv.mkDerivation rec {
     mv ../doc/pdf/miopengemm.pdf $docs/share/doc/miopengemm
   '';
 
+  passthru.tests = {
+    smoke-test = nixosTests.miopengemm;
+  };
+
   meta = with lib; {
     description = "OpenCL general matrix multiplication API for ROCm";
     homepage = "https://github.com/ROCmSoftwarePlatform/MIOpenGEMM";
