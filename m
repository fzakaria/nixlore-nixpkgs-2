From: "Julian Stecklina" <js@alien8.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] spike: move test to installCheck phase
Date: Sat, 30 Oct 2021 11:24:21 +0000
Message-ID: <143832.patch.5b66fc7e8879@nixpkgs.nixlore.dev>
In-Reply-To: <143832@nixpkgs.nixlore.dev>
References: <143832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143832/commits/5b66fc7e88792c8103aeddf7fd9c2899319a293e
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test doesn't need to run in an actual VM, so there is no harm in
moving it to the installCheck phase.
---
 nixos/tests/all-tests.nix                     |  1 -
 nixos/tests/spike.nix                         | 22 -------------------
 .../virtualization/spike/default.nix          | 19 ++++++++++++----
 3 files changed, 15 insertions(+), 27 deletions(-)
 delete mode 100644 nixos/tests/spike.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 847c9b7e5672..7b1141e2311f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -419,7 +419,6 @@ in
   sonarr = handleTest ./sonarr.nix {};
   spacecookie = handleTest ./spacecookie.nix {};
   spark = handleTestOn ["x86_64-linux"] ./spark {};
-  spike = handleTest ./spike.nix {};
   sslh = handleTest ./sslh.nix {};
   sssd = handleTestOn ["x86_64-linux"] ./sssd.nix {};
   sssd-ldap = handleTestOn ["x86_64-linux"] ./sssd-ldap.nix {};
diff --git a/nixos/tests/spike.nix b/nixos/tests/spike.nix
deleted file mode 100644
index 09035a156418..000000000000
--- a/nixos/tests/spike.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-import ./make-test-python.nix ({ pkgs, ... }:
-
-let
-  riscvPkgs = import ../.. { crossSystem = pkgs.lib.systems.examples.riscv64-embedded; };
-in
-{
-  name = "spike";
-  meta = with pkgs.lib.maintainers; { maintainers = [ blitz ]; };
-
-  machine = { pkgs, lib, ... }: {
-    environment.systemPackages = [ pkgs.spike riscvPkgs.riscv-pk riscvPkgs.hello ];
-  };
-
-  # Run the RISC-V hello applications using the proxy kernel on the
-  # Spike emulator and see whether we get the expected output.
-  testScript =
-    ''
-      machine.wait_for_unit("multi-user.target")
-      output = machine.succeed("spike -m64 $(which pk) $(which hello)")
-      assert "Hello, world!" in output
-    '';
-})
diff --git a/pkgs/applications/virtualization/spike/default.nix b/pkgs/applications/virtualization/spike/default.nix
index 054918dabf12..c300740407ee 100644
--- a/pkgs/applications/virtualization/spike/default.nix
+++ b/pkgs/applications/virtualization/spike/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchgit, dtc, nixosTests, fetchpatch }:
+{ lib, stdenv, fetchgit, dtc, fetchpatch, which }:
 
 stdenv.mkDerivation rec {
   pname = "spike";
@@ -28,9 +28,20 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
-  passthru.tests = {
-    can-run-hello-world = nixosTests.spike;
-  };
+  # To test whether spike is working, we run the RISC-V hello applications using the RISC-V proxy
+  # kernel on the Spike emulator and see whether we get the expected output.
+  doInstallCheck = true;
+  installCheckPhase =
+    let
+      riscvPkgs = import ../../../.. { crossSystem = lib.systems.examples.riscv64-embedded; };
+    in
+    ''
+      runHook preInstallCheck
+
+      $out/bin/spike -m64 ${riscvPkgs.riscv-pk}/bin/pk ${riscvPkgs.hello}/bin/hello | grep -Fq "Hello, world"
+
+      runHook postInstallCheck
+    '';
 
   meta = with lib; {
     description = "A RISC-V ISA Simulator";
