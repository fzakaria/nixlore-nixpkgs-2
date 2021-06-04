From: "Tyson Whitehead" <twhitehead@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/stage1-init: Add multi-device btrfs wait (closes #32588)
Date: Fri, 04 Jun 2021 17:42:15 +0000
Message-ID: <125711.patch.f5e46f1f0077@nixpkgs.nixlore.dev>
In-Reply-To: <125711@nixpkgs.nixlore.dev>
References: <125711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125711/commits/f5e46f1f00772d5912416f23621e9aac7cc9b72e
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/stage-1-init.sh | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
index ddaf985878e0..95d84e13c644 100644
--- a/nixos/modules/system/boot/stage-1-init.sh
+++ b/nixos/modules/system/boot/stage-1-init.sh
@@ -389,10 +389,12 @@ mountFS() {
 
     mkdir -p "/mnt-root$mountPoint"
 
+    # For BTFS, wait for all associated devices to show up (nixpkgs#32588)
     # For ZFS and CIFS mounts, retry a few times before giving up.
     # We do this for ZFS as a workaround for issue NixOS/nixpkgs#25383.
     local n=0
     while true; do
+        if [ "$fsType" == btrfs ]; then btrfs device ready "$device"; fi
         mount "/mnt-root$mountPoint" && break
         if [ \( "$fsType" != cifs -a "$fsType" != zfs \) -o "$n" -ge 10 ]; then fail; break; fi
         echo "retrying..."
