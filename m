From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] tillitis-qemu: 7.2.1 -> 8.0.0
Date: Fri, 21 Apr 2023 07:30:02 +0000
Message-ID: <227404.patch.40b71a8a3306@nixpkgs.nixlore.dev>
In-Reply-To: <227404@nixpkgs.nixlore.dev>
References: <227404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227404/commits/40b71a8a33069b21daedcf0f5d2e939926164e4f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tillitis/qemu.nix | 23 +++++++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/pkgs/misc/tillitis/qemu.nix b/pkgs/misc/tillitis/qemu.nix
index 4425c945ab4e..dddc5e16d326 100644
--- a/pkgs/misc/tillitis/qemu.nix
+++ b/pkgs/misc/tillitis/qemu.nix
@@ -5,14 +5,17 @@
 , qemu
 , git
 , buildPackages
+, writeScript
+, tillitis-qemu               # for passthru
+, tillitis-firmware-softcpu   # for passthru
 }:
 
 (qemu.override { enableDocs = false; })
   .overrideAttrs(previousAttrs: {
-  version = "7.2.1";
+  version = "8.0.0";
 
   # This is just `git rebase` of the tillitis fork forward to
-  # upstream v7.2.1, with a few very small and very obvious merge
+  # upstream v8.0.0, with a few very small and very obvious merge
   # conflicts fixed.
   #
   # An official rebase from tillits has been requested:
@@ -21,8 +24,8 @@
   src = fetchFromGitHub {
     owner = "amjoseph-nixpkgs";
     repo = "qemu";
-    rev = "e17b37e28046c7ca089db90dd3fa168cc0c02fce";
-    hash = "sha256-hQcEHU9dS5Z0z9YjUJdXJfkm42U3SXF4n0DcEleIeac=";
+    rev = "8464ccca2dfcad85b22821a10d4ff8e1740b9e4b";
+    hash = "sha256-AyCuszTHwlHlx/gYQzDBy6btWWSK8zCvmNjBgzPbSe4=";
     fetchSubmodules = true;
   };
 
@@ -46,4 +49,16 @@
     description = previousAttrs.meta.description + "(tillitis fork)";
     homepage = "https://github.com/tillitis/qemu/";
   };
+
+  passthru = {
+    run = writeScript "tillitis-qemu-run" ''
+      exec \
+        ${tillitis-qemu}/bin/qemu-system-riscv32 \
+        -nographic \
+        -M tk1,fifo=chrid \
+        -bios ${tillitis-firmware-softcpu}/firmware.elf \
+        -chardev pty,id=chrid \
+        "$@"
+    '';
+  };
 })
