From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] tillitis-firmware-softcpu: init at 23.03.1
Date: Fri, 21 Apr 2023 07:29:59 +0000
Message-ID: <227404.patch.758daec87d20@nixpkgs.nixlore.dev>
In-Reply-To: <227404@nixpkgs.nixlore.dev>
References: <227404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227404/commits/758daec87d20bb4959695ea09da9f5596a4ee551
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tillitis/firmware-softcpu.nix | 68 +++++++++++++++++++++++++
 pkgs/misc/tillitis/meta.nix             | 21 ++++++++
 pkgs/misc/tillitis/src.nix              | 12 +++++
 pkgs/top-level/all-packages.nix         |  2 +
 4 files changed, 103 insertions(+)
 create mode 100644 pkgs/misc/tillitis/firmware-softcpu.nix
 create mode 100644 pkgs/misc/tillitis/meta.nix
 create mode 100644 pkgs/misc/tillitis/src.nix

diff --git a/pkgs/misc/tillitis/firmware-softcpu.nix b/pkgs/misc/tillitis/firmware-softcpu.nix
new file mode 100644
index 000000000000..eb4247d888d4
--- /dev/null
+++ b/pkgs/misc/tillitis/firmware-softcpu.nix
@@ -0,0 +1,68 @@
+{ lib
+, stdenv
+, callPackage
+, fetchFromGitHub
+
+, overrideCC
+, buildPackages
+
+# We need a riscv32-none-targeted clang to build the software part
+# of the bitstream, but it is somewhat inaccurate to say that the
+# hostPlatform of this package is riscv32.
+, pkgsCross
+}:
+
+let
+  pkgsOnBuildForTarget = pkgsCross.tillitis.pkgsBuildTarget;
+  llvm_onBuildForTarget = pkgsOnBuildForTarget.llvmPackages_15;
+  tillitis-cpu-stdenv =
+    overrideCC
+      llvm_onBuildForTarget.stdenv
+      (pkgsOnBuildForTarget.targetPackages.wrapCCWith {
+        cc = llvm_onBuildForTarget.clangNoLibc.cc;
+        bintools = llvm_onBuildForTarget.bintools;
+        useCcForLibs = false;
+        inherit (buildPackages) coreutils gnugrep;
+      });
+
+in tillitis-cpu-stdenv.mkDerivation (finalAttrs: {
+  pname = "tillitis-key1-firmware-softcpu";
+  inherit (finalAttrs.src.passthru) version;
+
+  src = callPackage ./src.nix { };
+
+  # newer qemu (>=8.0.0) will fail if -DNOCONSOLE is used because it
+  # expects the firmware to declare an HTIF range, which the
+  # firmware won't do unless the console is enabled.
+  postPatch = ''
+    substituteInPlace Makefile --replace "-DNOCONSOLE" ""
+  '';
+
+  NIX_CFLAGS_LINK = "-fuse-ld=${llvm_onBuildForTarget.bintools}/bin/riscv32-none-elf-ld.lld";
+
+  sourceRoot = "source/hw/application_fpga";
+
+  hardeningDisable = [ "all" ];
+
+  enableParallelBuilding = true;
+
+  makeFlags = [
+    "firmware.elf"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out
+    cp firmware.elf $out/
+    runHook postInstall
+  '';
+
+  dontFixup = true;
+
+  meta = import ./meta.nix { inherit lib; } // {
+    description = "Tillitis Key1 Soft-CPU Firmware";
+  };
+})
+
+
+
diff --git a/pkgs/misc/tillitis/meta.nix b/pkgs/misc/tillitis/meta.nix
new file mode 100644
index 000000000000..c7e34140a703
--- /dev/null
+++ b/pkgs/misc/tillitis/meta.nix
@@ -0,0 +1,21 @@
+{ lib
+}:
+
+with lib;
+{
+  homepage = "https://tillitis.se/";
+
+  license = with lib.licenses; [
+    # LICENSES/README.md: "Unless otherwise noted, the project
+    # sources are licensed under the terms and conditions of the
+    # 'GNU General Public License v2.0 only'"
+    gpl2Only
+  ];
+
+  platforms = platforms.all;
+
+  # Because all of the software in this package is cross-compiled
+  # there is no need for Hydra to build it on more than one
+  # buildPlatform.
+  hydraPlatforms = [ "x86_64-linux" ];
+}
diff --git a/pkgs/misc/tillitis/src.nix b/pkgs/misc/tillitis/src.nix
new file mode 100644
index 000000000000..d5afd6289e18
--- /dev/null
+++ b/pkgs/misc/tillitis/src.nix
@@ -0,0 +1,12 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+}:
+
+fetchFromGitHub {
+  owner = "tillitis";
+  repo = "tillitis-key1";
+  rev = "47c7e55cba43673ea72070670a2b205841392316";
+  hash = "sha256-WjIWaQh57T6F+IZx5b0M4i3JrNGarliAw42eFT7guio=";
+  passthru.version = "23.03.1";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 909612e042c1..baea80aed25f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -39750,6 +39750,8 @@ with pkgs;
     });
   };
 
+  tillitis-firmware-softcpu = callPackage ../misc/tillitis/firmware-softcpu.nix { };
+
   duti = callPackage ../os-specific/darwin/duti {
     inherit (darwin.apple_sdk.frameworks) ApplicationServices;
   };
