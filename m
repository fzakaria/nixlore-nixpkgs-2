From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] wip! linux/generic: derive default kernel image based on platform
Date: Fri, 21 Jul 2023 19:32:04 +0000
Message-ID: <244706.patch.4a0d3f4ef778@nixpkgs.nixlore.dev>
In-Reply-To: <244706@nixpkgs.nixlore.dev>
References: <244706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244706/commits/4a0d3f4ef77847aaac70ca56024251c4fbe0e39a
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should probably use also kernel versions
---
 pkgs/os-specific/linux/kernel/generic.nix | 42 +++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index 1cedb270c0d1..b3be147996ae 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -106,6 +106,41 @@ let
     ia32Emulation = true;
   } // features) kernelPatches;
 
+
+  # Legacy compatibility layer for
+  # systems relying on `installTarget`
+  # being a property of the platform.
+  defaultKernelInstallTargets = [
+    stdenv.hostPlatform.linux-kernel.installTarget or
+    (defaultMapImageToTargets.${stdenv.hostPlatform.linux-kernel.target or "vmlinux"})
+  ];
+
+  # Default kernel target in the case no install target or kernelTarget is mentioned
+  # We aim to derive the "best" kernel given the current constraints.
+  defaultKernelTarget =
+  if stdenv.hostPlatform.isx86
+    then "bzImage"
+  else if stdenv.hostPlatform.isAarch64
+    then "Image.gz"
+  else if (stdenv.hostPlatform.isAarch || stdenv.hostPlatform.isArmv7)
+    then "vmlinuz"
+  else if stdenv.hostPlatform.isMips
+    then "vmlinux"
+  else if stdenv.hostPlatform.isRiscV
+    then "Image.xz"
+  else if stdenv.hostPlatform.isSparc64
+    then "Image.gz"
+  else if stdenv.hostPlatform.isSparc
+    then "vmlinux"
+  else if stdenv.hostPlatform.isS390
+    then "bzImage"
+  else if stdenv.hostplatform.isLoongArch64
+    then "Image.gz"
+  else "vmlinux";
+
+  finalKernelTarget = if kernelTarget == null then defaultKernelTarget else kernelTarget;
+  finalInstallTargets = if installTargets != [] then defaultKernelInstallTargets else installTargets;
+
   commonStructuredConfig = import ./common-config.nix {
     inherit lib stdenv version;
 
@@ -207,6 +242,9 @@ let
 
   kernel = (callPackage ./manual-config.nix { inherit lib stdenv buildPackages; }) (basicArgs // {
     inherit kernelPatches randstructSeed extraMakeFlags extraMeta configfile;
+    kernelTarget = finalKernelTarget;
+    # kernelTarget has precedence
+    installTargets = if installTargets != [ ] then finalInstallTargets else [ ];
     pos = builtins.unsafeGetAttrPos "version" args;
 
     config = { CONFIG_MODULES = "y"; CONFIG_FW_LOADER = "m"; };
@@ -215,6 +253,10 @@ let
   passthru = basicArgs // {
     features = kernelFeatures;
     inherit commonStructuredConfig structuredExtraConfig extraMakeFlags isZen isHardened isLibre;
+
+    kernelTarget = if kernelTarget == null then defaultKernelTarget else kernelTarget;
+    installTargets = if installTargets != [] then defaultKernelInstallTargets else installTargets;
+
     isXen = lib.warn "The isXen attribute is deprecated. All Nixpkgs kernels that support it now have Xen enabled." true;
 
     # Adds dependencies needed to edit the config:
