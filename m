From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tillitis-{gateware,firmware,qemu}: init at 23.03.1
Date: Mon, 24 Apr 2023 13:13:50 +0000
Message-ID: <227404.c1520139088@nixpkgs.nixlore.dev>
In-Reply-To: <227404@nixpkgs.nixlore.dev>
References: <227404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227404#issuecomment-1520139088
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/pkgs/misc/tillitis/default.nix b/pkgs/misc/tillitis/default.nix
new file mode 100644
index 00000000000..a6c8c994263
--- /dev/null
+++ b/pkgs/misc/tillitis/default.nix
@@ -0,0 +1,15 @@
+{ makeScopeWithSplicing
+, generateSplicesForMkScope
+}:
+
+makeScopeWithSplicing (generateSplicesForMkScope "tillitis") (_: { }) (_: { }) (self:
+let
+  inherit (self) callPackage;
+in
+{
+  firmware-softcpu = callPackage ./firmware-softcpu.nix { };
+  firmware-usb2serial = callPackage ./firmware-usb2serial.nix { };
+  gateware = callPackage ./gateware.nix { };
+  qemu = callPackage ./qemu.nix { };
+
+})
diff --git a/pkgs/misc/tillitis/qemu.nix b/pkgs/misc/tillitis/qemu.nix
index dddc5e16d32..d752566ba34 100644
--- a/pkgs/misc/tillitis/qemu.nix
+++ b/pkgs/misc/tillitis/qemu.nix
@@ -2,16 +2,15 @@
 , stdenv
 , fetchFromGitHub
 , fetchpatch
-, qemu
+, pkgs
 , git
 , buildPackages
 , writeScript
-, tillitis-qemu               # for passthru
-, tillitis-firmware-softcpu   # for passthru
+, firmware-softcpu               # for passthru
 }:
 
-(qemu.override { enableDocs = false; })
-  .overrideAttrs(previousAttrs: {
+(pkgs.qemu.override { enableDocs = false; })
+  .overrideAttrs(finalAttrs: previousAttrs: {
   version = "8.0.0";
 
   # This is just `git rebase` of the tillitis fork forward to
@@ -53,10 +52,10 @@
   passthru = {
     run = writeScript "tillitis-qemu-run" ''
       exec \
-        ${tillitis-qemu}/bin/qemu-system-riscv32 \
+        ${finalAttrs.finalPackage}/bin/qemu-system-riscv32 \
         -nographic \
         -M tk1,fifo=chrid \
-        -bios ${tillitis-firmware-softcpu}/firmware.elf \
+        -bios ${firmware-softcpu}/firmware.elf \
         -chardev pty,id=chrid \
         "$@"
     '';
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a1c8ded4c9d..eaba9f73d42 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -39750,10 +39750,7 @@ with pkgs;
     });
   };
 
-  tillitis-firmware-softcpu = callPackage ../misc/tillitis/firmware-softcpu.nix { };
-  tillitis-firmware-usb2serial = callPackage ../misc/tillitis/firmware-usb2serial.nix { };
-  tillitis-gateware = callPackage ../misc/tillitis/gateware.nix { };
-  tillitis-qemu = callPackage ../misc/tillitis/qemu.nix { };
+  tillitis = import ../misc/tillitis/default.nix { inherit makeScopeWithSplicing generateSplicesForMkScope; };
 
   duti = callPackage ../os-specific/darwin/duti {
     inherit (darwin.apple_sdk.frameworks) ApplicationServices;
```

conversion to a scope, LMK if you want me to commit it
