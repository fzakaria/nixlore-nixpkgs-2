From: "R-VdP" <141248+R-VdP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nixos-generate-config: include new device ID for virtio_scsi
Date: Wed, 19 Apr 2023 17:51:57 +0000
Message-ID: <227110.patch.0336e3889765@nixpkgs.nixlore.dev>
In-Reply-To: <227110@nixpkgs.nixlore.dev>
References: <227110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227110/commits/0336e38897651aa09ed8d9d9e46cf247c644458c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Device IDs found here:
https://devicehunt.com/view/type/pci/vendor/1AF4/device/1048

(cherry picked from commit 3078cdb78027e1b84a610a9d13ec2dfa52ce3233)
---
 nixos/modules/installer/tools/nixos-generate-config.pl | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
index 212b2b3cd23a..a6e26376750c 100644
--- a/nixos/modules/installer/tools/nixos-generate-config.pl
+++ b/nixos/modules/installer/tools/nixos-generate-config.pl
@@ -203,7 +203,7 @@ sub pciCheck {
     }
 
     # In case this is a virtio scsi device, we need to explicitly make this available.
-    if ($vendor eq "0x1af4" && $device eq "0x1004") {
+    if ($vendor eq "0x1af4" && ($device eq "0x1004" || $device eq "0x1048") ) {
         push @initrdAvailableKernelModules, "virtio_scsi";
     }
 
