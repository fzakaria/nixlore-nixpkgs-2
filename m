From: "David Arnold" <dar@xoe.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] installer: split sd-card into installer & base for bespoke image
Date: Tue, 26 Jan 2021 01:26:19 +0000
Message-ID: <110827.patch.3c744bf68d0d@nixpkgs.nixlore.dev>
In-Reply-To: <110827@nixpkgs.nixlore.dev>
References: <110827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110827/commits/3c744bf68d0dbfbe18f9b0d5487b843f29ed47c1
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../installer/sd-card/sd-image-aarch64-installer.nix        | 6 ++++++
 .../sd-card/sd-image-aarch64-new-kernel-installer.nix       | 6 ++++++
 nixos/modules/installer/sd-card/sd-image-aarch64.nix        | 1 -
 .../sd-card/sd-image-armv7l-multiplatform-installer.nix     | 6 ++++++
 .../installer/sd-card/sd-image-armv7l-multiplatform.nix     | 1 -
 .../installer/sd-card/sd-image-raspberryp4-installer.nix    | 6 ++++++
 .../installer/sd-card/sd-image-raspberrypi-installer.nix    | 6 ++++++
 nixos/modules/installer/sd-card/sd-image-raspberrypi.nix    | 1 -
 8 files changed, 30 insertions(+), 3 deletions(-)
 create mode 100644 nixos/modules/installer/sd-card/sd-image-aarch64-installer.nix
 create mode 100644 nixos/modules/installer/sd-card/sd-image-aarch64-new-kernel-installer.nix
 create mode 100644 nixos/modules/installer/sd-card/sd-image-armv7l-multiplatform-installer.nix
 create mode 100644 nixos/modules/installer/sd-card/sd-image-raspberryp4-installer.nix
 create mode 100644 nixos/modules/installer/sd-card/sd-image-raspberrypi-installer.nix

diff --git a/nixos/modules/installer/sd-card/sd-image-aarch64-installer.nix b/nixos/modules/installer/sd-card/sd-image-aarch64-installer.nix
new file mode 100644
index 000000000000..b9e8a3ec81f0
--- /dev/null
+++ b/nixos/modules/installer/sd-card/sd-image-aarch64-installer.nix
@@ -0,0 +1,6 @@
+{
+  imports = [
+    ../../profiles/installation-device.nix
+    ./sd-image-aarch64.nix
+  ];
+}
diff --git a/nixos/modules/installer/sd-card/sd-image-aarch64-new-kernel-installer.nix b/nixos/modules/installer/sd-card/sd-image-aarch64-new-kernel-installer.nix
new file mode 100644
index 000000000000..fdb6da31f4c6
--- /dev/null
+++ b/nixos/modules/installer/sd-card/sd-image-aarch64-new-kernel-installer.nix
@@ -0,0 +1,6 @@
+{
+  imports = [
+    ../../profiles/installation-device.nix
+    ./sd-image-aarch64-new-kernel.nix
+  ];
+}
diff --git a/nixos/modules/installer/sd-card/sd-image-aarch64.nix b/nixos/modules/installer/sd-card/sd-image-aarch64.nix
index e4ec2d6240d0..ea696cbbc71e 100644
--- a/nixos/modules/installer/sd-card/sd-image-aarch64.nix
+++ b/nixos/modules/installer/sd-card/sd-image-aarch64.nix
@@ -5,7 +5,6 @@
 {
   imports = [
     ../../profiles/base.nix
-    ../../profiles/installation-device.nix
     ./sd-image.nix
   ];
 
diff --git a/nixos/modules/installer/sd-card/sd-image-armv7l-multiplatform-installer.nix b/nixos/modules/installer/sd-card/sd-image-armv7l-multiplatform-installer.nix
new file mode 100644
index 000000000000..36b59b1ef938
--- /dev/null
+++ b/nixos/modules/installer/sd-card/sd-image-armv7l-multiplatform-installer.nix
@@ -0,0 +1,6 @@
+{
+  imports = [
+    ../../profiles/installation-device.nix
+    ./sd-image-armv7l-multiplatform.nix
+  ];
+}
diff --git a/nixos/modules/installer/sd-card/sd-image-armv7l-multiplatform.nix b/nixos/modules/installer/sd-card/sd-image-armv7l-multiplatform.nix
index d2ba611532e0..08f2fbaaaf22 100644
--- a/nixos/modules/installer/sd-card/sd-image-armv7l-multiplatform.nix
+++ b/nixos/modules/installer/sd-card/sd-image-armv7l-multiplatform.nix
@@ -5,7 +5,6 @@
 {
   imports = [
     ../../profiles/base.nix
-    ../../profiles/installation-device.nix
     ./sd-image.nix
   ];
 
diff --git a/nixos/modules/installer/sd-card/sd-image-raspberryp4-installer.nix b/nixos/modules/installer/sd-card/sd-image-raspberryp4-installer.nix
new file mode 100644
index 000000000000..8f2715569bee
--- /dev/null
+++ b/nixos/modules/installer/sd-card/sd-image-raspberryp4-installer.nix
@@ -0,0 +1,6 @@
+{
+  imports = [
+    ../../profiles/installation-device.nix
+    ./sd-image-raspberrypi4.nix
+  ];
+}
diff --git a/nixos/modules/installer/sd-card/sd-image-raspberrypi-installer.nix b/nixos/modules/installer/sd-card/sd-image-raspberrypi-installer.nix
new file mode 100644
index 000000000000..6bfbeb3cfcdb
--- /dev/null
+++ b/nixos/modules/installer/sd-card/sd-image-raspberrypi-installer.nix
@@ -0,0 +1,6 @@
+{
+  imports = [
+    ../../profiles/installation-device.nix
+    ./sd-image-raspberrypi.nix
+  ];
+}
diff --git a/nixos/modules/installer/sd-card/sd-image-raspberrypi.nix b/nixos/modules/installer/sd-card/sd-image-raspberrypi.nix
index 40a01f961771..d16d2d0fa28d 100644
--- a/nixos/modules/installer/sd-card/sd-image-raspberrypi.nix
+++ b/nixos/modules/installer/sd-card/sd-image-raspberrypi.nix
@@ -5,7 +5,6 @@
 {
   imports = [
     ../../profiles/base.nix
-    ../../profiles/installation-device.nix
     ./sd-image.nix
   ];
 
