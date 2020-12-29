From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modules-closure.sh: rewrite to use modinfo
Date: Tue, 29 Dec 2020 10:00:24 +0000
Message-ID: <107871.patch.54015902eda4@nixpkgs.nixlore.dev>
In-Reply-To: <107871@nixpkgs.nixlore.dev>
References: <107871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107871/commits/54015902eda419ee682444f9e52b93c7fe977aac
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/kernel/modules-closure.sh | 147 ++++++++++++-------
 1 file changed, 98 insertions(+), 49 deletions(-)

diff --git a/pkgs/build-support/kernel/modules-closure.sh b/pkgs/build-support/kernel/modules-closure.sh
index 3b3a38ea1d33..660d9d12b028 100644
--- a/pkgs/build-support/kernel/modules-closure.sh
+++ b/pkgs/build-support/kernel/modules-closure.sh
@@ -1,6 +1,6 @@
 source $stdenv/setup
 
-# When no modules are built, the $out/lib/modules directory will not
+# When no modules are built, the $kernel/lib/modules directory will not
 # exist. Because the rest of the script assumes it does exist, we
 # handle this special case first.
 if ! test -d "$kernel/lib/modules"; then
@@ -18,56 +18,36 @@ version=$(cd $kernel/lib/modules && ls -d *)
 
 echo "kernel version is $version"
 
-# Determine the dependencies of each root module.
 mkdir -p $out/lib/modules/"$version"
-touch closure
-for module in $rootModules; do
-    echo "root module: $module"
-    modprobe --config no-config -d $kernel --set-version "$version" --show-depends "$module" \
-    | while read cmd module args; do
-        case "$cmd" in
-            builtin)
-                touch found
-                echo "$module" >>closure
-                echo "  builtin dependency: $module";;
-            insmod)
-                touch found
-                if ! test -e "$module"; then
-                    echo "  dependency not found: $module"
-                    exit 1
-                fi
-                target=$(echo "$module" | sed "s^$NIX_STORE.*/lib/modules/^$out/lib/modules/^")
-                if test -e "$target"; then
-                    echo "  dependency already copied: $module"
-                    continue
-                fi
-                echo "$module" >>closure
-                echo "  copying dependency: $module"
-                mkdir -p $(dirname $target)
-                cp "$module" "$target"
-                # If the kernel is compiled with coverage instrumentation, it
-                # contains the paths of the *.gcda coverage data output files
-                # (which it doesn't actually use...).  Get rid of them to prevent
-                # the whole kernel from being included in the initrd.
-                nuke-refs "$target"
-                echo "$target" >> $out/insmod-list;;
-             *)
-                echo "  unexpected modprobe output: $cmd $module"
-                exit 1;;
-        esac
-    done || test -n "$allowMissing"
-    if ! test -e found; then
-        echo "  not found"
-        if test -z "$allowMissing"; then
-            exit 1
-        fi
-    else
-        rm found
-    fi
-done
-
 mkdir -p $out/lib/firmware
-for module in $(cat closure); do
+
+# Function that copies a kernel module ($1) to $out,
+# and bails out if the source path does not exist or
+# the target path already exists. Also applies nuke-refs.
+copy_module() {
+    local modulePath
+    modulePath="$1"
+
+    echo "  copy module: $modulePath"
+    test -e "$modulePath" || { echo "  module not found: $modulePath"; exit 1; }
+    target=$(echo "$modulePath" | sed "s^$NIX_STORE.*/lib/modules/^$out/lib/modules/^")
+    test ! -e "$target" || { echo "  module already there: $target"; exit 1; }
+
+    mkdir -p $(dirname $target)
+    cp "$modulePath" "$target"
+
+    # If the kernel is compiled with coverage instrumentation, it
+    # contains the paths of the *.gcda coverage data output files
+    # (which it doesn't actually use...).  Get rid of them to prevent
+    # the whole kernel from being included in the initrd.
+    nuke-refs "$target"
+    echo "$target" >> $out/insmod-list
+}
+
+# Function that copies the firmware for a kernel module ($1) to $out.
+copy_firmware(){
+    local module
+    module="$1"
     # for builtin modules, modinfo will reply with a wrong output looking like:
     #   $ modinfo -F firmware unix
     #   name:           unix
@@ -84,8 +64,77 @@ for module in $(cat closure); do
         cp "$firmware/lib/firmware/$i" "$out/lib/firmware/$i" 2>/dev/null \
             || echo "WARNING: missing firmware $i for module $module"
     done
+}
+
+# Resolve a module name / alias ($1) to (possibly several) module names.
+resolve_module(){
+    modinfo -b "$kernel" --set-version "$version" -F name "$1"
+}
+
+module_not_found(){
+    echo "could not find module: $1"
+    test -n "$allowMissing" || exit 1;
+}
+
+# Compute the filepath of a module ($1).
+module_path(){
+    modinfo -b "$kernel" --set-version "$version" -F filename "$1"
+}
+
+# Extract the dependencies of a module ($1).
+extract_depends(){
+    modinfo -b "$kernel" --set-version "$version" -F depends "$1" | tr ',' ' '
+}
+
+# Create an associative array `modulesArray` of module paths, indexed
+# by the module names themselves,
+#   modulesArray=([mod1]=mod1Path [mod2]=mod2Path [mod3]=mod3Path ...)
+# as well as an associative array `seenModules`, which functions as a set,
+# tracking (the names of) all modules already handled.
+#   seenModules=([mod1]="seen" ...)
+# Also check upfront if any root kernel modules are missing.
+declare -A modulesArray
+declare -A seenModules
+for root in $rootModules; do
+    resolved=$(resolve_module "$root") || module_not_found "$root"
+    for name in $resolved; do
+        echo "resolved root module $root to: $name"
+        modulesArray["$name"]=$(module_path "$name")
+        seenModules["$name"]="seen"
+    done
 done
 
+
+# Compute the dependency closure and call the function add_module
+# exactly once for every module (BFS style traversal).
+for (( ; ; )); do
+    if [ ${#modulesArray[@]} -le 0 ]; then
+        # modulesArray is empty, we are done
+        break
+    fi
+    for module in "${!modulesArray[@]}"; do
+        modulePath=${modulesArray["$module"]}
+        if [ "(builtin)" != "$modulePath" ]; then
+            # compute the dependencies
+            for dep in $(extract_depends "$module"); do
+                resolved=$(resolve_module "$dep") || module_not_found "$dep"
+                for name in $resolved; do
+                    echo "resolved dependency $dep of module $module to: $name"
+                    if ! [ ${seenModules["$name"]+x} ]; then
+                        seenModules["$name"]="seen"
+                        modulesArray["$name"]=$(module_path "$name")
+                    fi
+                done
+            done
+            # copy the module
+            copy_module "$modulePath"
+        fi
+        copy_firmware "$module"
+        unset -v modulesArray\["$module"\]
+    done
+done
+
+
 # copy module ordering hints for depmod
 cp $kernel/lib/modules/"$version"/modules.order $out/lib/modules/"$version"/.
 cp $kernel/lib/modules/"$version"/modules.builtin $out/lib/modules/"$version"/.
