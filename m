From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: Disable bond0 creation by bonding driver
Date: Mon, 21 Feb 2022 21:41:01 +0000
Message-ID: <161281.patch.8640ecc4f6bb@nixpkgs.nixlore.dev>
In-Reply-To: <161281@nixpkgs.nixlore.dev>
References: <161281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161281/commits/8640ecc4f6bb6b020d076b5d2adb670604e39a52
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linux defaults to creating a `bond0` interface when modprobing the
`bonding` driver, because the `max_bonds` option defaults to `1`¹.

This `bond0` interface is created with the default bond mode
`balance-rr`, which is most often undesirable.
Networkd in turn is unable to change this mode, since it does not
implement netdev recreation on parameter mismatch².

If we instead default `max_bonds=0` the driver will be loaded, but no
default interface will be created, leaving networkd in a better position
to set up the network configuration.

[1] https://www.kernel.org/doc/Documentation/networking/bonding.txt
[2] https://github.com/systemd/systemd/issues/9627
---
 .../kernel/bonding-dont-create-bond0.patch     | 18 ++++++++++++++++++
 pkgs/os-specific/linux/kernel/patches.nix      |  5 +++++
 pkgs/top-level/linux-kernels.nix               |  7 +++++++
 3 files changed, 30 insertions(+)
 create mode 100644 pkgs/os-specific/linux/kernel/bonding-dont-create-bond0.patch

diff --git a/pkgs/os-specific/linux/kernel/bonding-dont-create-bond0.patch b/pkgs/os-specific/linux/kernel/bonding-dont-create-bond0.patch
new file mode 100644
index 000000000000..3972959dbbbc
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/bonding-dont-create-bond0.patch
@@ -0,0 +1,18 @@
+Prevent the bonding driver to create a bond0 interface by default when
+loaded, as that conflicts with declarative configuration management and
+instead feels much like a side-effect.
+
+
+diff --git a/include/uapi/linux/if_bonding.h b/include/uapi/linux/if_bonding.h
+index d174914a837d..bf8e2af101a3 100644
+--- a/include/uapi/linux/if_bonding.h
++++ b/include/uapi/linux/if_bonding.h
+@@ -82,7 +82,7 @@
+ #define BOND_STATE_ACTIVE       0   /* link is active */
+ #define BOND_STATE_BACKUP       1   /* link is backup */
+ 
+-#define BOND_DEFAULT_MAX_BONDS  1   /* Default maximum number of devices to support */
++#define BOND_DEFAULT_MAX_BONDS  0   /* Default maximum number of devices to support */
+ 
+ #define BOND_DEFAULT_TX_QUEUES 16   /* Default number of tx queues per device */
+ 
diff --git a/pkgs/os-specific/linux/kernel/patches.nix b/pkgs/os-specific/linux/kernel/patches.nix
index f64a0a0ef158..8ca5f511155f 100644
--- a/pkgs/os-specific/linux/kernel/patches.nix
+++ b/pkgs/os-specific/linux/kernel/patches.nix
@@ -14,6 +14,11 @@
     };
   };
 
+  bonding_dont_create_bond0 =
+    { name = "bonding-dont-create-bond0";
+      patch = ./bonding-dont-create-bond0.patch;
+    };
+
   bridge_stp_helper =
     { name = "bridge-stp-helper";
       patch = ./bridge-stp-helper.patch;
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index d9a96164c6aa..d1ba033323f9 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -131,6 +131,7 @@ in {
 
     linux_5_4 = callPackage ../os-specific/linux/kernel/linux-5.4.nix {
       kernelPatches = [
+        kernelPatches.bonding_dont_create_bond0
         kernelPatches.bridge_stp_helper
         kernelPatches.request_key_helper
         kernelPatches.rtl8761b_support
@@ -139,6 +140,7 @@ in {
 
     linux_rt_5_4 = callPackage ../os-specific/linux/kernel/linux-rt-5.4.nix {
       kernelPatches = [
+        kernelPatches.bonding_dont_create_bond0
         kernelPatches.bridge_stp_helper
         kernelPatches.request_key_helper
       ];
@@ -146,6 +148,7 @@ in {
 
     linux_5_10 = callPackage ../os-specific/linux/kernel/linux-5.10.nix {
       kernelPatches = [
+        kernelPatches.bonding_dont_create_bond0
         kernelPatches.bridge_stp_helper
         kernelPatches.request_key_helper
       ];
@@ -153,6 +156,7 @@ in {
 
     linux_rt_5_10 = callPackage ../os-specific/linux/kernel/linux-rt-5.10.nix {
       kernelPatches = [
+        kernelPatches.bonding_dont_create_bond0
         kernelPatches.bridge_stp_helper
         kernelPatches.request_key_helper
         kernelPatches.export-rt-sched-migrate
@@ -161,6 +165,7 @@ in {
 
     linux_5_15 = callPackage ../os-specific/linux/kernel/linux-5.15.nix {
       kernelPatches = [
+        kernelPatches.bonding_dont_create_bond0
         kernelPatches.bridge_stp_helper
         kernelPatches.request_key_helper
       ];
@@ -168,6 +173,7 @@ in {
 
     linux_5_16 = callPackage ../os-specific/linux/kernel/linux-5.16.nix {
       kernelPatches = [
+        kernelPatches.bonding_dont_create_bond0
         kernelPatches.bridge_stp_helper
         kernelPatches.request_key_helper
       ];
@@ -176,6 +182,7 @@ in {
     linux_testing = let
       testing = callPackage ../os-specific/linux/kernel/linux-testing.nix {
         kernelPatches = [
+          kernelPatches.bonding_dont_create_bond0
           kernelPatches.bridge_stp_helper
           kernelPatches.request_key_helper
         ];
