From: "Jacob Moody" <moody@posixcafe.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skiboot-qemu: init at 7.1
Date: Wed, 27 Sep 2023 18:42:57 +0000
Message-ID: <257699.patch.7a0e3e054748@nixpkgs.nixlore.dev>
In-Reply-To: <257699@nixpkgs.nixlore.dev>
References: <257699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257699/commits/7a0e3e05474822e2b30243eb8f7141f44bb8cbb1
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

skiboot-blackbird: init at 04-16-2019
skiboot-talos: init at 04-16-2019
---
 nixos/tests/all-tests.nix       |  1 +
 nixos/tests/skiboot.nix         | 23 ++++++++++++++
 pkgs/misc/skiboot/default.nix   | 55 +++++++++++++++++++++++++++++++++
 pkgs/misc/skiboot/targets.nix   | 46 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  4 +++
 5 files changed, 129 insertions(+)
 create mode 100644 nixos/tests/skiboot.nix
 create mode 100644 pkgs/misc/skiboot/default.nix
 create mode 100644 pkgs/misc/skiboot/targets.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 9fae33a9b347..7fa5836480cc 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -720,6 +720,7 @@ in {
   signal-desktop = handleTest ./signal-desktop.nix {};
   simple = handleTest ./simple.nix {};
   sing-box = handleTest ./sing-box.nix {};
+  skiboot = handleTest ./skiboot.nix {};
   slurm = handleTest ./slurm.nix {};
   smokeping = handleTest ./smokeping.nix {};
   snapcast = handleTest ./snapcast.nix {};
diff --git a/nixos/tests/skiboot.nix b/nixos/tests/skiboot.nix
new file mode 100644
index 000000000000..ced22ba1e17c
--- /dev/null
+++ b/nixos/tests/skiboot.nix
@@ -0,0 +1,23 @@
+import ./make-test-python.nix ({ pkgs, ... }: {
+  name = "skiboot";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ moody ];
+  };
+
+  nodes.machine =
+    { pkgs, ... }:
+
+    {
+      environment.systemPackages = with pkgs; [
+        skiboot-qemu
+        qemu
+      ];
+
+      virtualisation.memorySize = 1536;
+    };
+
+  testScript = ''
+    hw = "Hello World!"
+    assert hw in machine.succeed("qemu-system-ppc64 -M powernv8 -cpu power8 -nographic -bios ${pkgs.skiboot-qemu}/skiboot.lid -kernel ${pkgs.skiboot-qemu.test}/hello_kernel")
+  '';
+})
diff --git a/pkgs/misc/skiboot/default.nix b/pkgs/misc/skiboot/default.nix
new file mode 100644
index 000000000000..67a898266b55
--- /dev/null
+++ b/pkgs/misc/skiboot/default.nix
@@ -0,0 +1,55 @@
+{ stdenv
+, lib
+, pkgsCross
+, openssl
+, nixosTests
+, hardware
+, fetchFromGitHub
+, fetchgit
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "skiboot-${hardware}";
+
+  strictDeps = true;
+  enableParallelBuilding = true;
+
+  # openssl is used for signing during build time and also linked against
+  nativeBuildInputs = [ pkgsCross.ppc64.buildPackages.gcc openssl ];
+  buildInputs = [ openssl ];
+  hardeningDisable = [ "format" ];
+
+  prePatch = ''
+    patchShebangs --build make_version.sh libstb/sign-with-local-keys.sh
+  '';
+  buildPhase = ''
+    runHook preBuild
+
+    export NIX_CFLAGS_COMPILE=$NIX_CFLAGS_COMPILE" -Wno-error"
+    export CROSS=powerpc64-unknown-linux-gnuabielfv2-
+    export SKIBOOT_VERSION=v${finalAttrs.version}
+    make
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp skiboot.lid* $out
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "OPAL boot and runtime firmware for POWER";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ moody ];
+    platforms = lib.platforms.all;
+  };
+
+} // ((import ./targets.nix) {
+  inherit fetchFromGitHub fetchgit nixosTests;
+})."${hardware}")
+
diff --git a/pkgs/misc/skiboot/targets.nix b/pkgs/misc/skiboot/targets.nix
new file mode 100644
index 000000000000..a40ebd4bec8f
--- /dev/null
+++ b/pkgs/misc/skiboot/targets.nix
@@ -0,0 +1,46 @@
+{ fetchFromGitHub, fetchgit, nixosTests }:
+
+{
+  qemu = {
+    version = "7.1";
+    src = fetchFromGitHub {
+      owner = "open-power";
+      repo = "skiboot";
+      rev = "v7.1";
+      hash = "sha256-G3NZDVGj/4Or3IgVazBYKZAQQaEr4MoMjytFBW/c774=";
+    };
+
+    outputs = [ "out" "test" ];
+    postBuild = ''
+      make test/hello_world/hello_kernel/hello_kernel
+    '';
+    postInstall = ''
+      mkdir -p $test
+      cp test/hello_world/hello_kernel/hello_kernel $test
+    '';
+
+    passthru.tests.qemu = nixosTests.skiboot;
+    meta.homepage = "https://github.com/open-power/skiboot";
+  };
+
+  blackbird = {
+    version = "04-16-2019";
+    src = fetchgit {
+      url = "https://git.raptorcs.com/git/blackbird-skiboot";
+      rev = "852ac62f47cce2d442f9296641fcda9cfecce041";
+      hash = "sha256-gJAladH4qpIqK0W40UlgWhMhJfIFEPokz2epnnMQ7IE=";
+    };
+    meta.homepage = "https://git.raptorcs.com/git/blackbird-skiboot";
+  };
+
+  talos = {
+    version = "04-16-2019";
+    src = fetchgit {
+      url = "https://git.raptorcs.com/git/talos-skiboot";
+      rev = "9858186353f2203fe477f316964e03609d12fd1d";
+      hash = "sha256-+FWoKBWEganVA9CnMJ3yGgWLKdL0Oa+W9dWVcGC3qRQ=";
+    };
+    meta.homepage = "https://git.raptorcs.com/git/talos-skiboot";
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 492bee921f13..416ddfab4fc1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13025,6 +13025,10 @@ with pkgs;
 
   senpai = callPackage ../applications/networking/irc/senpai { };
 
+  skiboot-qemu = callPackage ../misc/skiboot { hardware = "qemu"; };
+  skiboot-blackbird = callPackage ../misc/skiboot { hardware = "blackbird"; };
+  skiboot-talos = callPackage ../misc/skiboot { hardware = "talos"; };
+
   skim = callPackage ../tools/misc/skim { };
 
   seashells = callPackage ../applications/misc/seashells { };
