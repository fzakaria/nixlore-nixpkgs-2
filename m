From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/27] ubootOdroidC4: Use prefixed meson64-tools
Date: Tue, 13 Apr 2021 21:46:55 +0000
Message-ID: <119371.patch.781556cad8a5@nixpkgs.nixlore.dev>
In-Reply-To: <119371@nixpkgs.nixlore.dev>
References: <119371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119371/commits/781556cad8a50c443273ee97f400ff76b2ec58a9
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/uboot/amlogic.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/misc/uboot/amlogic.nix b/pkgs/misc/uboot/amlogic.nix
index ef8a7464b5df..022d857e795a 100644
--- a/pkgs/misc/uboot/amlogic.nix
+++ b/pkgs/misc/uboot/amlogic.nix
@@ -97,30 +97,30 @@
     ];
 
     postBuild = ''
-      pkg --type bl30 --output bl30_new.bin \
+      meson64-pkg --type bl30 --output bl30_new.bin \
         $FIPDIR/bl30.bin $FIPDIR/bl301.bin
 
-      pkg --type bl2 --output bl2_new.bin \
+      meson64-pkg --type bl2 --output bl2_new.bin \
         $FIPDIR/bl2.bin $FIPDIR/acs.bin
 
-      bl30sig --input bl30_new.bin \
+      meson64-bl30sig --input bl30_new.bin \
         --output bl30_new.bin.g12a.enc --level v3
 
-      bl3sig --input  bl30_new.bin.g12a.enc \
+      meson64-bl3sig --input  bl30_new.bin.g12a.enc \
         --output bl30_new.bin.enc --level v3 --type bl30
 
-      bl3sig --input $FIPDIR/bl31.img \
+      meson64-bl3sig --input $FIPDIR/bl31.img \
         --output bl31.img.enc --level v3 --type bl31
 
       # The lz4 compression here introduces a timestamp in the build.
       faketime -f "1970-01-01 00:00:01" \
-      bl3sig --input u-boot.bin --compress lz4 \
+      meson64-bl3sig --input u-boot.bin --compress lz4 \
         --output bl33.bin.enc --level v3 --type bl33 --compress lz4
 
-      bl2sig --input bl2_new.bin \
+      meson64-bl2sig --input bl2_new.bin \
         --output bl2.n.bin.sig
 
-      bootmk --output u-boot.bin \
+      meson64-bootmk --output u-boot.bin \
         --bl2 bl2.n.bin.sig --bl30 bl30_new.bin.enc --bl31 bl31.img.enc --bl33 bl33.bin.enc \
         --ddrfw1 $FIPDIR/ddr4_1d.fw \
         --ddrfw2 $FIPDIR/ddr4_2d.fw \
