From: "citriqa" <git-noreply@citri.qa>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] makeModulesClosure: include zstd-compressed firmware
Date: Thu, 01 Jun 2023 18:25:05 +0000
Message-ID: <235431.patch.36329797d1ee@nixpkgs.nixlore.dev>
In-Reply-To: <235431@nixpkgs.nixlore.dev>
References: <235431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235431/commits/36329797d1ee9a2a64117c111f60a0c7e1fa1bdd
X-GitHub-Login: citriqa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS does not make use of this currently, but it could be configured to.
---
 pkgs/build-support/kernel/modules-closure.sh | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/kernel/modules-closure.sh b/pkgs/build-support/kernel/modules-closure.sh
index b7a2a7bbad6a..2acb5b88be1a 100644
--- a/pkgs/build-support/kernel/modules-closure.sh
+++ b/pkgs/build-support/kernel/modules-closure.sh
@@ -67,14 +67,22 @@ for module in $rootModules; do
 done
 
 copy_blob() {
-        mkdir -p "$out/lib/firmware/$(dirname "$i")"
-        echo "firmware for $module: $i"
-        for name in "$i" "$i.xz" ""; do
-            [ -z "$name" ] && echo "WARNING: missing firmware $i for module $module"
-            if cp "$firmware/lib/firmware/$name" "$out/lib/firmware/$name" 2>/dev/null; then
-                break
+    local sourcefile="$firmware/lib/firmware/$2"
+    local targetfile="$out/lib/firmware/$2"
+    mkdir -p "$out/lib/firmware/$(dirname "$2")"
+    echo "firmware for $1: $2"
+    if [ -e "$sourcefile" ]; then
+        cp -f "$sourcefile" "$targetfile"
+    else # if we already copied an uncompressed version there's no point also copying a compressed one
+        local found=0
+        for extension in "xz" "zstd"; do
+            if [ -e "$sourcefile.$extension" ]; then
+                found=1
+                cp -f "$sourcefile.$extension" "$targetfile.$extension"
             fi
         done
+        [ $found -eq 1 ] || echo "WARNING: missing firmware $2 for module $1"
+    fi
 }
 
 mkdir -p $out/lib/firmware
