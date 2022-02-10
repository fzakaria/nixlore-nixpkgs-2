From: "Martin Schwaighofer" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] sd-image: remove unnecessary subshell
Date: Thu, 10 Feb 2022 13:34:50 +0000
Message-ID: <158967.patch.0c67f190b188@nixpkgs.nixlore.dev>
In-Reply-To: <158967@nixpkgs.nixlore.dev>
References: <158967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158967/commits/0c67f190b188ba25fc087bfae33eedcc5235a762
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

replace the subshell surrounding this block with cd before and after

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 nixos/modules/installer/sd-card/sd-image.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/installer/sd-card/sd-image.nix b/nixos/modules/installer/sd-card/sd-image.nix
index c6b5e43ee1f0..ad9b803b1d1e 100644
--- a/nixos/modules/installer/sd-card/sd-image.nix
+++ b/nixos/modules/installer/sd-card/sd-image.nix
@@ -233,14 +233,15 @@ in
 
         find firmware -exec touch --date=2000-01-01 {} +
         # Copy the populated /boot/firmware into the SD image
-        (cd firmware;
+        cd firmware
         # Force a fixed order in mcopy for better determinism, and avoid file globbing
         for d in $(find . -type d -mindepth 1 | sort); do
           faketime "2000-01-01 00:00:00" mmd -i ../firmware_part.img "::/$d"
         done
         for f in $(find . -type f | sort); do
           mcopy -pvm -i ../firmware_part.img "$f" "::/$f"
-        done)
+        done
+        cd ..
 
         # Verify the FAT partition before copying it.
         fsck.vfat -vn firmware_part.img
