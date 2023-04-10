From: "Alexander Shpilkin" <ashpilkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/grub: use Memtest86+ on UEFI systems
Date: Mon, 10 Apr 2023 18:47:30 +0000
Message-ID: <225616.patch.24a9c83b9663@nixpkgs.nixlore.dev>
In-Reply-To: <225616@nixpkgs.nixlore.dev>
References: <225616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225616/commits/24a9c83b9663e431071710cc462db0f2e0c129bf
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../system/boot/loader/grub/memtest.nix       | 20 +++++--------------
 1 file changed, 5 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/system/boot/loader/grub/memtest.nix b/nixos/modules/system/boot/loader/grub/memtest.nix
index ccb6e8cc3caf..b24648befa1f 100644
--- a/nixos/modules/system/boot/loader/grub/memtest.nix
+++ b/nixos/modules/system/boot/loader/grub/memtest.nix
@@ -19,11 +19,8 @@ in
         default = false;
         type = types.bool;
         description = lib.mdDoc ''
-          Make Memtest86+ (or MemTest86 if EFI support is enabled),
-          a memory testing program, available from the
-          GRUB boot menu. MemTest86 is an unfree program, so
-          this requires `allowUnfree` to be set to
-          `true`.
+          Make Memtest86+, a memory testing program, available from the
+          GRUB boot menu.
         '';
       };
 
@@ -65,20 +62,13 @@ in
 
   config = mkMerge [
     (mkIf (cfg.enable && efiSupport) {
-      assertions = [
-        {
-          assertion = cfg.params == [];
-          message = "Parameters are not available for MemTest86";
-        }
-      ];
-
       boot.loader.grub.extraFiles = {
-        "memtest86.efi" = "${pkgs.memtest86-efi}/BOOTX64.efi";
+        "memtest.efi" = "${memtest86}/memtest.efi";
       };
 
       boot.loader.grub.extraEntries = ''
-        menuentry "Memtest86" {
-          chainloader /memtest86.efi
+        menuentry "Memtest86+" {
+          chainloader /memtest.efi ${toString cfg.params}
         }
       '';
     })
