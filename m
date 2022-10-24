From: "Madoura" <madouura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.rccl: init
Date: Mon, 24 Oct 2022 13:09:57 +0000
Message-ID: <197543.patch.7e3f66a54827@nixpkgs.nixlore.dev>
In-Reply-To: <197543@nixpkgs.nixlore.dev>
References: <197543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197543/commits/7e3f66a54827931ce12250defbf7312d7ee951ea
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                   |  1 +
 nixos/tests/rccl.nix                        | 15 +++++++++++++++
 pkgs/development/libraries/rccl/default.nix |  5 +++++
 3 files changed, 21 insertions(+)
 create mode 100644 nixos/tests/rccl.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index a3253339c035..24ef8bf77f3d 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -540,6 +540,7 @@ in {
   radarr = handleTest ./radarr.nix {};
   radicale = handleTest ./radicale.nix {};
   rasdaemon = handleTest ./rasdaemon.nix {};
+  rccl = handleTest ./rccl.nix {};
   redis = handleTest ./redis.nix {};
   redmine = handleTest ./redmine.nix {};
   restartByActivationScript = handleTest ./restart-by-activation-script.nix {};
diff --git a/nixos/tests/rccl.nix b/nixos/tests/rccl.nix
new file mode 100644
index 000000000000..badc7c4f9a9a
--- /dev/null
+++ b/nixos/tests/rccl.nix
@@ -0,0 +1,15 @@
+import ./make-test-python.nix ({ lib, pkgs, ... }:
+
+with lib;
+
+{
+  name = "rccl";
+  meta.maintainers = with maintainers; [ Madouura ];
+  nodes.machine = { };
+
+  # This will likely always fail due to this being a virtual machine with no gpu
+  testScript = ''
+    machine.wait_for_unit("default.target")
+    machine.succeed("${(pkgs.rccl.override { buildTests = true; }).test}/bin/UnitTests")
+  '';
+})
diff --git a/pkgs/development/libraries/rccl/default.nix b/pkgs/development/libraries/rccl/default.nix
index 440705b2c017..cef8b9f5f554 100644
--- a/pkgs/development/libraries/rccl/default.nix
+++ b/pkgs/development/libraries/rccl/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, nixosTests
 , cmake
 , rocm-cmake
 , rocm-runtime
@@ -74,6 +75,10 @@ stdenv.mkDerivation rec {
     rmdir $out/bin
   '';
 
+  passthru.tests = {
+    smoke-test = nixosTests.rccl;
+  };
+
   meta = with lib; {
     description = "ROCm communication collectives library";
     homepage = "https://github.com/ROCmSoftwarePlatform/rccl";
