From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] lib/systems/platforms: drop `target` for x86, aarch64-multiplatform and riscv-multiplatform
Date: Fri, 21 Jul 2023 19:32:05 +0000
Message-ID: <244706.patch.4058b556aa68@nixpkgs.nixlore.dev>
In-Reply-To: <244706@nixpkgs.nixlore.dev>
References: <244706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244706/commits/4058b556aa68f352c1264adba18e166d3c411d3a
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To exercise our KBUILD_IMAGE setup.
---
 lib/systems/platforms.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
index 0b6a9f3891da..4080e703fba6 100644
--- a/lib/systems/platforms.nix
+++ b/lib/systems/platforms.nix
@@ -14,7 +14,6 @@ rec {
       baseConfig = "defconfig";
       # Build whatever possible as a module, if not stated in the extra config.
       autoModules = true;
-      target = "bzImage";
     };
   };
 
@@ -27,7 +26,6 @@ rec {
       name = "PowerNV";
 
       baseConfig = "powernv_defconfig";
-      target = "vmlinux";
       autoModules = true;
       # avoid driver/FS trouble arising from unusual page size
       extraConfig = ''
@@ -384,7 +382,6 @@ rec {
         # which our initrd builder can't currently do easily.
         USB_XHCI_TEGRA m
       '';
-      target = "Image";
     };
     gcc = {
       arch = "armv8-a";
@@ -534,7 +531,6 @@ rec {
   riscv-multiplatform = {
     linux-kernel = {
       name = "riscv-multiplatform";
-      target = "Image";
       autoModules = true;
       baseConfig = "defconfig";
       DTB = true;
