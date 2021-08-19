From: "Alexander Vieth" <aovieth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] librem-ec-acpi-dkms: init at 0.9.1
Date: Thu, 19 Aug 2021 19:39:25 +0000
Message-ID: <134856.patch.90e4f108348e@nixpkgs.nixlore.dev>
In-Reply-To: <134856@nixpkgs.nixlore.dev>
References: <134856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134856/commits/90e4f108348e004aad4f2ea34f8b7d9d858bdbc2
X-GitHub-Login: avieth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Users of NixOS on the Librem 14 laptop from Purism will want to include
this out-of-tree kernel module in their system configuration

  boot.extraModulePackages = with config.boot.kernelPackages;
    [ librem-ec-acpi-dkms ];
---
 .../linux/purism/librem-ec-acpi-dkms.nix      | 36 +++++++++++++++++++
 .../linux/purism/librem-ec-acpi-dkms.patch    | 16 +++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 54 insertions(+)
 create mode 100644 pkgs/os-specific/linux/purism/librem-ec-acpi-dkms.nix
 create mode 100644 pkgs/os-specific/linux/purism/librem-ec-acpi-dkms.patch

diff --git a/pkgs/os-specific/linux/purism/librem-ec-acpi-dkms.nix b/pkgs/os-specific/linux/purism/librem-ec-acpi-dkms.nix
new file mode 100644
index 000000000000..7983e54f6eca
--- /dev/null
+++ b/pkgs/os-specific/linux/purism/librem-ec-acpi-dkms.nix
@@ -0,0 +1,36 @@
+{ lib, stdenv, fetchgit, kernel }:
+
+stdenv.mkDerivation rec {
+  pname = "librem-ec-acpi-dkms-${version}-${kernel.version}";
+  version = "0.9.1";
+
+  src = fetchgit {
+    url = "https://source.puri.sm/nicole.faerber/librem-ec-acpi-dkms.git";
+    rev = "9be1cc47fbe245f84adb5979c61ce74ae7f68b83";
+    sha256 = "1qnbfj60i8nn2ahgj2zp5ixd79bb0wl1ld36x3igws2f3c0f5pfi";
+  };
+
+  hardeningDisable = [ "pic" ];
+
+  KERNEL_DIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
+  INSTALL_MOD_PATH = placeholder "out";
+
+  nativeBuildInputs = kernel.moduleBuildDependencies;
+
+  buildFlags = [ "all" ];
+
+  installFlags = [ "DEPMOD=true" ];
+  enableParallelBuilding = true;
+
+  patches = [
+    ./librem-ec-acpi-dkms.patch
+  ];
+
+  meta = with lib; {
+    homepage = "https://source.puri.sm/nicole.faerber/librem-ec-acpi-dkms";
+    maintainers = [maintainers.avieth];
+    license = lib.licenses.gpl2;
+    description = "Kernel module for the Purism Librem EC ACPI DKMS";
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/os-specific/linux/purism/librem-ec-acpi-dkms.patch b/pkgs/os-specific/linux/purism/librem-ec-acpi-dkms.patch
new file mode 100644
index 000000000000..a1b214a65356
--- /dev/null
+++ b/pkgs/os-specific/linux/purism/librem-ec-acpi-dkms.patch
@@ -0,0 +1,16 @@
+diff --git a/Makefile b/Makefile
+index d8d3f91..47abc37 100644
+--- a/Makefile
++++ b/Makefile
+@@ -1,8 +1,10 @@
+ obj-m := librem_ec_acpi.o
+-KERNEL_DIR = /lib/modules/$(shell uname -r)/build
+ 
+ all:
+ 	$(MAKE) -C "$(KERNEL_DIR)" M="$(PWD)" modules
+ 
++install:
++	$(MAKE) -C "$(KERNEL_DIR)" M="$(PWD)" modules_install
++
+ clean:
+ 	$(MAKE) -C "$(KERNEL_DIR)" M="$(PWD)" clean
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 16f912eb548e..483f82a3bd8d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21334,6 +21334,8 @@ with pkgs;
 
     it87 = callPackage ../os-specific/linux/it87 {};
 
+    librem-ec-acpi-dkms = callPackage ../os-specific/linux/purism/librem-ec-acpi-dkms.nix {};
+
     asus-wmi-sensors = callPackage ../os-specific/linux/asus-wmi-sensors {};
 
     ena = callPackage ../os-specific/linux/ena {};
