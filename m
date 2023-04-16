From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ovmf: support riscv64
Date: Sun, 16 Apr 2023 14:47:51 +0000
Message-ID: <226485.patch.6bf50a943f88@nixpkgs.nixlore.dev>
In-Reply-To: <226485@nixpkgs.nixlore.dev>
References: <226485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226485/commits/6bf50a943f88d90ad826312a9b55e051343ddbdc
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...support-split-code-and-vars-binaries.patch | 115 ++++++++++++++++++
 .../virtualization/OVMF/default.nix           |  33 +++--
 2 files changed, 136 insertions(+), 12 deletions(-)
 create mode 100644 pkgs/applications/virtualization/OVMF/0001-RiscVVirt-support-split-code-and-vars-binaries.patch

diff --git a/pkgs/applications/virtualization/OVMF/0001-RiscVVirt-support-split-code-and-vars-binaries.patch b/pkgs/applications/virtualization/OVMF/0001-RiscVVirt-support-split-code-and-vars-binaries.patch
new file mode 100644
index 000000000000..0ab6af8182ff
--- /dev/null
+++ b/pkgs/applications/virtualization/OVMF/0001-RiscVVirt-support-split-code-and-vars-binaries.patch
@@ -0,0 +1,115 @@
+From 6b73457af11c89ec097c1d589831db8c9175d901 Mon Sep 17 00:00:00 2001
+From: Raito Bezarius <masterancpp@gmail.com>
+Date: Sun, 16 Apr 2023 16:14:57 +0200
+Subject: [PATCH] RiscVVirt: support split code and vars binaries
+
+---
+ OvmfPkg/RiscVVirt/RiscVVirtQemu.fdf | 92 +++++++++++++++++++++++++++++
+ 1 file changed, 92 insertions(+)
+
+diff --git a/OvmfPkg/RiscVVirt/RiscVVirtQemu.fdf b/OvmfPkg/RiscVVirt/RiscVVirtQemu.fdf
+index 354c9271d1..4ab01fc5ca 100644
+--- a/OvmfPkg/RiscVVirt/RiscVVirtQemu.fdf
++++ b/OvmfPkg/RiscVVirt/RiscVVirtQemu.fdf
+@@ -24,6 +24,98 @@ gUefiOvmfPkgTokenSpaceGuid.PcdOvmfDxeMemFvBase|gUefiOvmfPkgTokenSpaceGuid.PcdOvm
+ FV = FVMAIN_COMPACT
+ 
+ !include VarStore.fdf.inc
++
++#
++# Build the variable store and the firmware code as separate flash device
++# images.
++#
++[FD.QEMU_EFI]
++BaseAddress   = $(CODE_BASE_ADDRESS)
++Size          = $(CODE_SIZE)
++ErasePolarity = 1
++BlockSize     = $(BLOCK_SIZE)
++NumBlocks     = $(CODE_BLOCKS)
++
++0x00000000|$(CODE_SIZE)
++gUefiOvmfPkgTokenSpaceGuid.PcdOvmfDxeMemFvBase|gUefiOvmfPkgTokenSpaceGuid.PcdOvmfDxeMemFvSize
++FV = FVMAIN_COMPACT
++
++[FD.QEMU_VARS]
++BaseAddress   = $(FW_BASE_ADDRESS)
++# Size          = $(VARS_SIZE)
++Size          = 0xc0000
++ErasePolarity = 1
++BlockSize     = 0x40000
++NumBlocks     = 3
++
++0x00000000|$(VARS_LIVE_SIZE)
++gEfiMdeModulePkgTokenSpaceGuid.PcdFlashNvStorageVariableBase|gEfiMdeModulePkgTokenSpaceGuid.PcdFlashNvStorageVariableSize
++#
++# NV_VARIABLE_STORE
++#
++DATA = {
++  ## This is the EFI_FIRMWARE_VOLUME_HEADER
++  # ZeroVector []
++  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
++  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
++  # FileSystemGuid: gEfiSystemNvDataFvGuid         =
++  #   { 0xFFF12B8D, 0x7696, 0x4C8B,
++  #     { 0xA9, 0x85, 0x27, 0x47, 0x07, 0x5B, 0x4F, 0x50 }}
++  0x8D, 0x2B, 0xF1, 0xFF, 0x96, 0x76, 0x8B, 0x4C,
++  0xA9, 0x85, 0x27, 0x47, 0x07, 0x5B, 0x4F, 0x50,
++  # FvLength: 0x20000
++  0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x00, 0x00,
++  # Signature "_FVH"       # Attributes
++  0x5f, 0x46, 0x56, 0x48, 0xff, 0xfe, 0x04, 0x00,
++  # HeaderLength # CheckSum # ExtHeaderOffset #Reserved #Revision
++  0x48, 0x00, 0x39, 0xF1, 0x00, 0x00, 0x00, 0x02,
++  # Blockmap[0]: 0x20 Blocks * 0x1000 Bytes / Block
++  0x00, 0x08, 0x00, 0x00, 0x00, 0x10, 0x00, 0x00,
++  # Blockmap[1]: End
++  0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
++  ## This is the VARIABLE_STORE_HEADER
++!if $(SECURE_BOOT_ENABLE) == TRUE
++  # Signature: gEfiAuthenticatedVariableGuid =
++  #   { 0xaaf32c78, 0x947b, 0x439a,
++  #     { 0xa1, 0x80, 0x2e, 0x14, 0x4e, 0xc3, 0x77, 0x92 }}
++  0x78, 0x2c, 0xf3, 0xaa, 0x7b, 0x94, 0x9a, 0x43,
++  0xa1, 0x80, 0x2e, 0x14, 0x4e, 0xc3, 0x77, 0x92,
++!else
++  # Signature: gEfiVariableGuid =
++  #   { 0xddcf3616, 0x3275, 0x4164,
++  #     { 0x98, 0xb6, 0xfe, 0x85, 0x70, 0x7f, 0xfe, 0x7d }}
++  0x16, 0x36, 0xcf, 0xdd, 0x75, 0x32, 0x64, 0x41,
++  0x98, 0xb6, 0xfe, 0x85, 0x70, 0x7f, 0xfe, 0x7d,
++!endif
++  # Size: 0x40000 (gEfiMdeModulePkgTokenSpaceGuid.PcdFlashNvStorageVariableSize) -
++  #         0x48 (size of EFI_FIRMWARE_VOLUME_HEADER) = 0x3FFB8
++  # This can speed up the Variable Dispatch a bit.
++  0xB8, 0xFF, 0x03, 0x00,
++  # FORMATTED: 0x5A #HEALTHY: 0xFE #Reserved: UINT16 #Reserved1: UINT32
++  0x5A, 0xFE, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
++}
++
++0x00040000|$(VARS_FTW_WORKING_SIZE)
++gEfiMdeModulePkgTokenSpaceGuid.PcdFlashNvStorageFtwWorkingBase|gEfiMdeModulePkgTokenSpaceGuid.PcdFlashNvStorageFtwWorkingSize
++#
++#NV_FTW_WROK
++#
++DATA = {
++  # EFI_FAULT_TOLERANT_WORKING_BLOCK_HEADER->Signature = gEdkiiWorkingBlockSignatureGuid         =
++  #  { 0x9e58292b, 0x7c68, 0x497d, { 0xa0, 0xce, 0x65,  0x0, 0xfd, 0x9f, 0x1b, 0x95 }}
++  0x2b, 0x29, 0x58, 0x9e, 0x68, 0x7c, 0x7d, 0x49,
++  0xa0, 0xce, 0x65,  0x0, 0xfd, 0x9f, 0x1b, 0x95,
++  # Crc:UINT32            #WorkingBlockValid:1, WorkingBlockInvalid:1, Reserved
++  0x2c, 0xaf, 0x2c, 0x64, 0xFE, 0xFF, 0xFF, 0xFF,
++  # WriteQueueSize: UINT64
++  0xE0, 0x0F, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
++}
++
++0x00080000|$(VARS_FTW_SPARE_SIZE)
++gEfiMdeModulePkgTokenSpaceGuid.PcdFlashNvStorageFtwSpareBase|gEfiMdeModulePkgTokenSpaceGuid.PcdFlashNvStorageFtwSpareSize
++#
++#NV_FTW_SPARE
++
+ ################################################################################
+ 
+ [FV.DXEFV]
+-- 
+2.39.2
+
diff --git a/pkgs/applications/virtualization/OVMF/default.nix b/pkgs/applications/virtualization/OVMF/default.nix
index 7350765ab5d2..66c1dfebc059 100644
--- a/pkgs/applications/virtualization/OVMF/default.nix
+++ b/pkgs/applications/virtualization/OVMF/default.nix
@@ -15,6 +15,8 @@ let
     "OvmfPkg/OvmfPkgX64.dsc"
   else if stdenv.hostPlatform.isAarch then
     "ArmVirtPkg/ArmVirtQemu.dsc"
+  else if stdenv.hostPlatform.isRiscV64 then
+    "OvmfPkg/RiscVVirt/RiscVVirtQemu.dsc"
   else
     throw "Unsupported architecture";
 
@@ -24,8 +26,11 @@ let
     i686 = "FV/OVMF";
     x86_64 = "FV/OVMF";
     aarch64 = "FV/AAVMF";
+    riscv64 = "FV/RISCV_VIRT";
   };
 
+  cpuName = stdenv.hostPlatform.parsed.cpu.name;
+  suffix = suffixes."${cpuName}" or (throw "Host cpu name `${cpuName}` is not supported in this OVMF derivation!");
 in
 
 edk2.mkDerivation projectDscPath (finalAttrs: {
@@ -52,30 +57,34 @@ edk2.mkDerivation projectDscPath (finalAttrs: {
     cp ${seabios}/Csm16.bin OvmfPkg/Csm/Csm16/Csm16.bin
   '';
 
-  postFixup = if stdenv.hostPlatform.isAarch then ''
+  # FIXME: remove me when https://github.com/tianocore/edk2/pull/4275 lands in a stable release.
+  patches = [
+    ./0001-RiscVVirt-support-split-code-and-vars-binaries.patch
+  ];
+
+  postFixup =
+  let
+    shortName = builtins.elemAt (lib.splitString "/" suffix) 1;
+  in ''
     mkdir -vp $fd/FV
-    mkdir -vp $fd/AAVMF
+    mkdir -vp $fd/${suffix}
+    mkdir -vp $fd/${shortName}
     mv -v $out/FV/QEMU_{EFI,VARS}.fd $fd/FV
 
     # Use Debian dir layout: https://salsa.debian.org/qemu-team/edk2/blob/debian/debian/rules
-    dd of=$fd/FV/AAVMF_CODE.fd  if=/dev/zero bs=1M    count=64
-    dd of=$fd/FV/AAVMF_CODE.fd  if=$fd/FV/QEMU_EFI.fd conv=notrunc
-    dd of=$fd/FV/AAVMF_VARS.fd  if=/dev/zero bs=1M    count=64
+    dd of=$fd/${suffix}_CODE.fd  if=/dev/zero bs=1M    count=64
+    dd of=$fd/${suffix}_CODE.fd  if=$fd/FV/QEMU_EFI.fd conv=notrunc
+    dd of=$fd/${suffix}_VARS.fd  if=/dev/zero bs=1M    count=64
 
     # Also add symlinks for Fedora dir layout: https://src.fedoraproject.org/cgit/rpms/edk2.git/tree/edk2.spec
-    ln -s $fd/FV/AAVMF_CODE.fd $fd/AAVMF/QEMU_EFI-pflash.raw
-    ln -s $fd/FV/AAVMF_VARS.fd $fd/AAVMF/vars-template-pflash.raw
-  '' else ''
-    mkdir -vp $fd/FV
-    mv -v $out/FV/OVMF{,_CODE,_VARS}.fd $fd/FV
+    ln -sf $fd/${suffix}_CODE.fd $fd/${shortName}/QEMU_EFI-pflash.raw
+    ln -sf $fd/${suffix}_VARS.fd $fd/${shortName}/vars-template-pflash.raw
   '';
 
   dontPatchELF = true;
 
   passthru =
   let
-    cpuName = stdenv.hostPlatform.parsed.cpu.name;
-    suffix = suffixes."${cpuName}" or (throw "Host cpu name `${cpuName}` is not supported in this OVMF derivation!");
     prefix = "${finalAttrs.finalPackage.fd}/${suffix}";
   in {
     firmware  = "${prefix}_CODE.fd";
