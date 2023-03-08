From: "Gerolf Vent" <dev@gerolfvent.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stage-1: resolved conflict of reserved delimiter ':' in device names bcachefs uses ':' in device paths to separate multiple devices, but it might occur in valid device paths too. If for example a device path in /dev/disk/by-id is used that contains a ':', the stage 1 init will split that path and wait for two devices that will never exist. This additional check for bcachefs tests, whether the splitted paths are absolute and in /dev, which very likely would not happen with normal device paths.
Date: Wed, 08 Mar 2023 12:49:43 +0000
Message-ID: <220147.patch.6e877749c697@nixpkgs.nixlore.dev>
In-Reply-To: <220147@nixpkgs.nixlore.dev>
References: <220147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220147/commits/6e877749c697413f3be12025ef9e4fda1563648f
X-GitHub-Login: gerolf-vent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/stage-1-init.sh | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
index af57310bda7d..7c8229d7a48d 100644
--- a/nixos/modules/system/boot/stage-1-init.sh
+++ b/nixos/modules/system/boot/stage-1-init.sh
@@ -90,6 +90,15 @@ waitDevice() {
     # uses this for multi-device filesystems, i.e. /dev/sda1:/dev/sda2:/dev/sda3
     local IFS=':'
 
+    # Check whether the delimiter is really used for bcachefs (i.e. it's
+    # elements are device nodes). In other cases the delimiter might occur in
+    # valid device filenames (e.g. /dev/disk/by-id/...)
+    for dev in $device; do
+        if ! [ "${dev:0:5}" = "/dev/" ]; then
+            IFS=
+        fi
+    done
+
     # USB storage devices tend to appear with some delay.  It would be
     # great if we had a way to synchronously wait for them, but
     # alas...  So just wait for a few seconds for the device to
