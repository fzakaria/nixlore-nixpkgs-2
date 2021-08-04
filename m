From: "Yuval Kogman" <nothingmuch@woobling.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librem-ec-acpi: init at 0.9.1
Date: Wed, 04 Aug 2021 21:33:47 +0000
Message-ID: <132706.patch.015095ebc203@nixpkgs.nixlore.dev>
In-Reply-To: <132706@nixpkgs.nixlore.dev>
References: <132706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132706/commits/015095ebc203ee96a8c1156bd6b0458ac7e8af9f
X-GitHub-Login: nothingmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This kernel module is required for power management on Purism Librem 14
laptops.

This is more or less copied from the system76-acpi package, whose
upstream is the basis for librem-ec-acpi.

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../linux/librem-ec-acpi/default.nix          | 40 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/os-specific/linux/librem-ec-acpi/default.nix

diff --git a/pkgs/os-specific/linux/librem-ec-acpi/default.nix b/pkgs/os-specific/linux/librem-ec-acpi/default.nix
new file mode 100644
index 000000000000..2eb6c7fbc4e3
--- /dev/null
+++ b/pkgs/os-specific/linux/librem-ec-acpi/default.nix
@@ -0,0 +1,40 @@
+{ lib, stdenv, fetchFromGitLab, kernel }:
+let
+  version = "0.9.1";
+in
+stdenv.mkDerivation {
+  name = "librem-ec-acpi-module-${version}-${kernel.version}";
+
+  passthru.moduleName = "librem_ec_acpi";
+
+  src = fetchFromGitLab {
+    domain = "source.puri.sm";
+    owner = "nicole.faerber";
+    repo = "librem-ec-acpi-dkms";
+    rev = "v${version}";
+    sha256 = "1qnbfj60i8nn2ahgj2zp5ixd79bb0wl1ld36x3igws2f3c0f5pfi";
+  };
+
+  hardeningDisable = [ "pic" ];
+
+  nativeBuildInputs = kernel.moduleBuildDependencies;
+
+  buildFlags = [
+    "KERNEL_DIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+  ];
+
+  installPhase = ''
+    install -D librem_ec_acpi.ko $out/lib/modules/${kernel.modDirVersion}/misc/librem_ec_acpi.ko
+  '';
+
+  meta = with lib; {
+    license = [ licenses.gpl2Only ];
+    platforms = [ "i686-linux" "x86_64-linux" ];
+    broken = versionOlder kernel.version "5.13";
+    description = "Librem Embedded Controller ACPI Driver (DKMS)";
+    homepage = "https://source.puri.sm/nicole.faerber/librem-ec-acpi-dkms";
+    longDescription = ''
+      This provides the librem_ec_acpi in-tree driver for systems missing it.
+    '';
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 454180cbf111..c00a4ab15824 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21407,6 +21407,8 @@ in
 
     system76-io = callPackage ../os-specific/linux/system76-io { };
 
+    librem-ec-acpi = callPackage ../os-specific/linux/librem-ec-acpi { };
+
     tmon = callPackage ../os-specific/linux/tmon { };
 
     tp_smapi = callPackage ../os-specific/linux/tp_smapi { };
