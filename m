From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/generic-extlinux-compatible: Add specialisations to boot menu
Date: Mon, 26 Dec 2022 02:03:27 +0000
Message-ID: <207779.patch.b116ce554839@nixpkgs.nixlore.dev>
In-Reply-To: <207779@nixpkgs.nixlore.dev>
References: <207779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207779/commits/b116ce554839c2ea89c0cd18d197cfa352db23cb
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../extlinux-conf-builder.sh                  | 32 +++++++++++--------
 1 file changed, 18 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh b/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
index 5601c30827d6..b1801722f03c 100644
--- a/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
+++ b/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
@@ -104,23 +104,27 @@ addEntry() {
     echo "  INITRD ../nixos/$(basename $initrd)"
     echo "  APPEND init=$path/init $extraParams"
 
-    if [ -n "$noDeviceTree" ]; then
-        return
-    fi
-
-    if [ -d "$dtbDir" ]; then
-        # if a dtbName was specified explicitly, use that, else use FDTDIR
-        if [ -n "$dtbName" ]; then
-            echo "  FDT ../nixos/$(basename $dtbs)/${dtbName}"
+    if [ -z "$noDeviceTree" ] ; then
+        if [ -d "$dtbDir" ]; then
+            # if a dtbName was specified explicitly, use that, else use FDTDIR
+            if [ -n "$dtbName" ]; then
+                echo "  FDT ../nixos/$(basename $dtbs)/${dtbName}"
+            else
+                echo "  FDTDIR ../nixos/$(basename $dtbs)"
+            fi
         else
-            echo "  FDTDIR ../nixos/$(basename $dtbs)"
-        fi
-    else
-        if [ -n "$dtbName" ]; then
-            echo "Explicitly requested dtbName $dtbName, but there's no FDTDIR - bailing out." >&2
-            exit 1
+            if [ -n "$dtbName" ]; then
+                echo "Explicitly requested dtbName $dtbName, but there's no FDTDIR - bailing out." >&2
+                exit 1
+            fi
         fi
     fi
+
+    if [ -d $path/specialisation ]; then
+        for link in $((ls -d $path/specialisation/* ) | sort -n); do
+            addEntry $link "$tag-$(basename $link)"
+        done
+    fi
 }
 
 tmpFile="$target/extlinux/extlinux.conf.tmp.$$"
