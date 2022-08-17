From: "penglei" <penglei@ybyte.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/boot/stage-1-init: umount /findiso in stage-1
Date: Wed, 17 Aug 2022 07:28:37 +0000
Message-ID: <187073.patch.6393cb765e0b@nixpkgs.nixlore.dev>
In-Reply-To: <187073@nixpkgs.nixlore.dev>
References: <187073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187073/commits/6393cb765e0b6ee5fc57abb4fabaf4b58a7521e1
X-GitHub-Login: penglei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/stage-1-init.sh | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
index 337064034efb..994aa0e33cbf 100644
--- a/nixos/modules/system/boot/stage-1-init.sh
+++ b/nixos/modules/system/boot/stage-1-init.sh
@@ -555,6 +555,9 @@ while read -u 3 mountPoint; do
 
       umount /tmp-iso
       rmdir /tmp-iso
+      if [ -n "$isoPath" ] && [ $fsType = "iso9660" ] && mountpoint -q /findiso; then
+       umount /findiso
+      fi
       continue
     fi
 
