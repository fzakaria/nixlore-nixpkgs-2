From: "Bryan A. S" <bryanasdev000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] etcd: default to etcd_3_5
Date: Wed, 17 Nov 2021 01:06:35 +0000
Message-ID: <146331.patch.bcc8d3b47e68@nixpkgs.nixlore.dev>
In-Reply-To: <146331@nixpkgs.nixlore.dev>
References: <146331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146331/commits/bcc8d3b47e6843220fd28e72669a220fe0247ee5
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/from_md/release-notes/rl-2211.section.xml   | 10 ++++++++++
 nixos/doc/manual/release-notes/rl-2211.section.md      |  2 ++
 nixos/tests/etcd.nix                                   |  2 +-
 pkgs/top-level/all-packages.nix                        |  2 +-
 4 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
index 864b6e47db26..92eb949409db 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
@@ -95,6 +95,16 @@
           PHP now defaults to PHP 8.1, updated from 8.0.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          etcd now defaults to 3.5, updated from 3.3, which brings some
+          deprecations. See the etcd dos on
+          <link xlink:href="https://etcd.io/docs/v3.6/upgrades/upgrade_3_4/">upgrade
+          etcd from 3.3 to 3.4</link> and
+          <link xlink:href="https://etcd.io/docs/v3.3/upgrades/upgrade_3_5/">upgrade
+          etcd from 3.4 to 3.5</link> for more details.
+        </para>
+      </listitem>
       <listitem>
         <para>
           <literal>hardware.nvidia</literal> has a new option
diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
index d4059e739322..5ad0cd9668dc 100644
--- a/nixos/doc/manual/release-notes/rl-2211.section.md
+++ b/nixos/doc/manual/release-notes/rl-2211.section.md
@@ -46,6 +46,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - PHP now defaults to PHP 8.1, updated from 8.0.
 
+- etcd now defaults to 3.5, updated from 3.3, which brings some deprecations. See the etcd dos on [upgrade etcd from 3.3 to 3.4](https://etcd.io/docs/v3.6/upgrades/upgrade_3_4/) and [upgrade etcd from 3.4 to 3.5](https://etcd.io/docs/v3.3/upgrades/upgrade_3_5/) for more details.
+
 - `hardware.nvidia` has a new option `open` that can be used to opt in the opensource version of NVIDIA kernel driver. Note that the driver's support for GeForce and Workstation GPUs is still alpha quality, see [NVIDIA Releases Open-Source GPU Kernel Modules](https://developer.nvidia.com/blog/nvidia-releases-open-source-gpu-kernel-modules/) for the official announcement.
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/tests/etcd.nix b/nixos/tests/etcd.nix
index 9844cbb1c0c2..818ff3b0848d 100644
--- a/nixos/tests/etcd.nix
+++ b/nixos/tests/etcd.nix
@@ -10,7 +10,7 @@ import ./make-test-python.nix ({ pkgs, ... } : {
   nodes = {
     node = { ... }: {
       services.etcd.enable = true;
-      services.etcd.package = pkgs.etcd_3_4;
+      services.etcd.package = pkgs.etcd;
     };
   };
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 759067e98c04..d7e8fdf62bef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22141,7 +22141,7 @@ with pkgs;
 
   ergochat = callPackage ../servers/irc/ergochat { };
 
-  etcd = etcd_3_3;
+  etcd = etcd_3_5;
   etcd_3_3 = callPackage ../servers/etcd/3.3.nix { };
   etcd_3_4 = callPackage ../servers/etcd/3.4.nix { };
   etcd_3_5 = callPackage ../servers/etcd/3.5.nix { };
