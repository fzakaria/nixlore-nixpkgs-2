From: "Alexander Vieth" <aovieth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] librem-ec-acpi-dkms: style fixes
Date: Thu, 19 Aug 2021 19:39:26 +0000
Message-ID: <134856.patch.1b3159e9887d@nixpkgs.nixlore.dev>
In-Reply-To: <134856@nixpkgs.nixlore.dev>
References: <134856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134856/commits/1b3159e9887d385110b5257a16b1e691cb243b4a
X-GitHub-Login: avieth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/purism/librem-ec-acpi-dkms.nix      | 36 ------------------
 .../linux/purism/librem-ec-acpi-dkms.patch    | 16 --------
 .../purism/librem-ec-acpi-dkms/default.nix    | 38 +++++++++++++++++++
 .../librem-ec-acpi-dkms.patch                 | 16 ++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 5 files changed, 55 insertions(+), 53 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/purism/librem-ec-acpi-dkms.nix
 delete mode 100644 pkgs/os-specific/linux/purism/librem-ec-acpi-dkms.patch
 create mode 100644 pkgs/os-specific/linux/purism/librem-ec-acpi-dkms/default.nix
 create mode 100644 pkgs/os-specific/linux/purism/librem-ec-acpi-dkms/librem-ec-acpi-dkms.patch

diff --git a/pkgs/os-specific/linux/purism/librem-ec-acpi-dkms.nix b/pkgs/os-specific/linux/purism/librem-ec-acpi-dkms.nix
deleted file mode 100644
index 7983e54f6eca..000000000000
--- a/pkgs/os-specific/linux/purism/librem-ec-acpi-dkms.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ lib, stdenv, fetchgit, kernel }:
-
-stdenv.mkDerivation rec {
-  pname = "librem-ec-acpi-dkms-${version}-${kernel.version}";
-  version = "0.9.1";
-
-  src = fetchgit {
-    url = "https://source.puri.sm/nicole.faerber/librem-ec-acpi-dkms.git";
-    rev = "9be1cc47fbe245f84adb5979c61ce74ae7f68b83";
-    sha256 = "1qnbfj60i8nn2ahgj2zp5ixd79bb0wl1ld36x3igws2f3c0f5pfi";
-  };
-
-  hardeningDisable = [ "pic" ];
-
-  KERNEL_DIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
-  INSTALL_MOD_PATH = placeholder "out";
-
-  nativeBuildInputs = kernel.moduleBuildDependencies;
-
-  buildFlags = [ "all" ];
-
-  installFlags = [ "DEPMOD=true" ];
-  enableParallelBuilding = true;
-
-  patches = [
-    ./librem-ec-acpi-dkms.patch
-  ];
-
-  meta = with lib; {
-    homepage = "https://source.puri.sm/nicole.faerber/librem-ec-acpi-dkms";
-    maintainers = [maintainers.avieth];
-    license = lib.licenses.gpl2;
-    description = "Kernel module for the Purism Librem EC ACPI DKMS";
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/os-specific/linux/purism/librem-ec-acpi-dkms.patch b/pkgs/os-specific/linux/purism/librem-ec-acpi-dkms.patch
deleted file mode 100644
index a1b214a65356..000000000000
--- a/pkgs/os-specific/linux/purism/librem-ec-acpi-dkms.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-diff --git a/Makefile b/Makefile
-index d8d3f91..47abc37 100644
---- a/Makefile
-+++ b/Makefile
-@@ -1,8 +1,10 @@
- obj-m := librem_ec_acpi.o
--KERNEL_DIR = /lib/modules/$(shell uname -r)/build
- 
- all:
- 	$(MAKE) -C "$(KERNEL_DIR)" M="$(PWD)" modules
- 
-+install:
-+	$(MAKE) -C "$(KERNEL_DIR)" M="$(PWD)" modules_install
-+
- clean:
- 	$(MAKE) -C "$(KERNEL_DIR)" M="$(PWD)" clean
diff --git a/pkgs/os-specific/linux/purism/librem-ec-acpi-dkms/default.nix b/pkgs/os-specific/linux/purism/librem-ec-acpi-dkms/default.nix
new file mode 100644
index 000000000000..8a4fffbac2b2
--- /dev/null
+++ b/pkgs/os-specific/linux/purism/librem-ec-acpi-dkms/default.nix
@@ -0,0 +1,38 @@
+{ lib, stdenv, fetchFromGitLab, kernel }:
+
+stdenv.mkDerivation rec {
+  pname = "librem-ec-acpi-dkms";
+  version = "0.9.1-${kernel.version}";
+
+  src = fetchFromGitLab {
+    domain = "source.puri.sm";
+    owner = "nicole.faerber";
+    repo = "librem-ec-acpi-dkms";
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
+    maintainers = [ maintainers.avieth ];
+    license = lib.licenses.gpl2;
+    description = "Kernel module for the Purism Librem EC ACPI DKMS";
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/os-specific/linux/purism/librem-ec-acpi-dkms/librem-ec-acpi-dkms.patch b/pkgs/os-specific/linux/purism/librem-ec-acpi-dkms/librem-ec-acpi-dkms.patch
new file mode 100644
index 000000000000..a1b214a65356
--- /dev/null
+++ b/pkgs/os-specific/linux/purism/librem-ec-acpi-dkms/librem-ec-acpi-dkms.patch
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
index 483f82a3bd8d..a68e10311507 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21334,7 +21334,7 @@ with pkgs;
 
     it87 = callPackage ../os-specific/linux/it87 {};
 
-    librem-ec-acpi-dkms = callPackage ../os-specific/linux/purism/librem-ec-acpi-dkms.nix {};
+    librem-ec-acpi-dkms = callPackage ../os-specific/linux/purism/librem-ec-acpi-dkms {};
 
     asus-wmi-sensors = callPackage ../os-specific/linux/asus-wmi-sensors {};
 
