From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] linux/generic: take a kernelTarget argument and deprecates legacy install targets
Date: Fri, 21 Jul 2023 19:31:58 +0000
Message-ID: <244706.patch.85d162eaa86f@nixpkgs.nixlore.dev>
In-Reply-To: <244706@nixpkgs.nixlore.dev>
References: <244706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244706/commits/85d162eaa86fb04a3c3243254d52b0299a9228cb
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nowadays, most architectures supports `KBUILD_IMAGE` which is
set by the architecture-specific Makefile or can be overriden by the user
Before that, we were using Makefile "install targets" such as "uinstall" for uImage,
"zinstall" for zImage, etc.

We move them into a "legacy" list which is used by default if `kernelTarget` is null.
---
 pkgs/os-specific/linux/kernel/generic.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index 660521349053..1cedb270c0d1 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -1,3 +1,12 @@
+let
+  # Map of images representations to legacy Makefile targets.
+  defaultMapImageToTargets = {
+    "uImage" = "uinstall";
+    "zImage" = "zinstall";
+    "Image.gz" = "zinstall";
+    "vmlinux" = "install";
+  };
+in
 { buildPackages
 , callPackage
 , perl
@@ -57,6 +66,11 @@
 # easy overrides to stdenv.hostPlatform.linux-kernel members
 , autoModules ? stdenv.hostPlatform.linux-kernel.autoModules or true
 , preferBuiltin ? stdenv.hostPlatform.linux-kernel.preferBuiltin or false
+, kernelTarget ? null
+# FIXME: this should go whenever we can rely on KBUILD_IMAGE to install
+# our kernel targets, MIPS is probably the only recent kernel in-tree
+# which does not support that yet.
+, installTargets ? [ ]
 , kernelArch ? stdenv.hostPlatform.linuxArch
 , kernelTests ? []
 , nixosTests
