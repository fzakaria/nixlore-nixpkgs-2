From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/etc: Rework make-etc.sh
Date: Thu, 22 Jul 2021 07:54:12 +0000
Message-ID: <131035.patch.4909233267b6@nixpkgs.nixlore.dev>
In-Reply-To: <131035@nixpkgs.nixlore.dev>
References: <131035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131035/commits/4909233267b641bece32d5af6b374ce17655c752
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit changes the data format from 5 arrays to one big JSON file
which ensures special characters (like \n) don't break anything.

For this to work, make-etc.sh needs jq and will create a big list from
\0-separated values (see the comment in the file).

Also this commit quotes all variables, sets useful shell options,
and fixes all shellcheck issues. Additionally, we show all errors before
exiting instead of exiting on the first error. And finally, rename
source to src since source is a bash keyword.

Closes #130935
---
 nixos/modules/system/boot/systemd.nix |  2 +-
 nixos/modules/system/etc/etc.nix      | 14 ++---
 nixos/modules/system/etc/make-etc.sh  | 77 ++++++++++++++++-----------
 3 files changed, 54 insertions(+), 39 deletions(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index abd8ab29caef..e19097759267 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -1045,7 +1045,7 @@ in
           done
         '' + concatMapStrings (name: optionalString (hasPrefix "tmpfiles.d/" name) ''
           rm -f $out/${removePrefix "tmpfiles.d/" name}
-        '') config.system.build.etc.targets;
+        '') config.system.build.etc.passthru.targets;
       }) + "/*";
 
       "systemd/system-generators" = { source = hooks "generators" cfg.generators; };
diff --git a/nixos/modules/system/etc/etc.nix b/nixos/modules/system/etc/etc.nix
index a450f303572e..363f4e5659eb 100644
--- a/nixos/modules/system/etc/etc.nix
+++ b/nixos/modules/system/etc/etc.nix
@@ -16,12 +16,14 @@ let
     preferLocalBuild = true;
     allowSubstitutes = false;
 
-    /* !!! Use toXML. */
-    sources = map (x: x.source) etc';
-    targets = map (x: x.target) etc';
-    modes = map (x: x.mode) etc';
-    users  = map (x: x.user) etc';
-    groups  = map (x: x.group) etc';
+    nativeBuildInputs = [ pkgs.jq ];
+
+    # Filter etc' down to the attributes we need
+    entries = builtins.toJSON (map (x: { inherit (x) source target mode user group; }) etc');
+    passAsFile = [ "entries" ];
+
+    # This is needed for the systemd module
+    passthru.targets = map (x: x.target) etc';
   };
 
 in
diff --git a/nixos/modules/system/etc/make-etc.sh b/nixos/modules/system/etc/make-etc.sh
index aabfb5e88a65..111aa6c54384 100644
--- a/nixos/modules/system/etc/make-etc.sh
+++ b/nixos/modules/system/etc/make-etc.sh
@@ -1,45 +1,58 @@
-source $stdenv/setup
-
-mkdir -p $out/etc
-
-set -f
-sources_=($sources)
-targets_=($targets)
-modes_=($modes)
-users_=($users)
-groups_=($groups)
-set +f
-
-for ((i = 0; i < ${#targets_[@]}; i++)); do
-    source="${sources_[$i]}"
-    target="${targets_[$i]}"
-
-    if [[ "$source" =~ '*' ]]; then
+# Ensure the script fails properly
+set -euo pipefail
+
+# shellcheck disable=SC1091,SC2154
+source "$stdenv/setup"
+
+# shellcheck disable=SC2154
+mkdir -p "$out/etc"
+
+# This reads the JSON into a big array named 'entries'.
+# Essentially, the jq converts every entry into a \0-separated
+# string of the specified fields source, mode, ....
+# Then all these strings are \0-separated as well and fed into
+# readarray, resulting in a big list of blocks of the 5 fields.
+# \0-separating the strings ensures **any** character can be part
+# of any of the fields (since \0 is not a valid character in paths).
+# shellcheck disable=SC2154
+readarray -d $'\0' -t entries < <(jq -rj '[.[] | [.source, .target, .mode, .user, .group] | join("\u0000")] | join("\u0000")' < "${entriesPath}")
+
+ret=0
+for ((i = 0; i < ${#entries[@]}; i+=5)); do
+    src="${entries[$i]}"
+    target="${entries[$i + 1]}"
+    mode="${entries[$i + 2]}"
+    user="${entries[$i + 3]}"
+    group="${entries[$i + 4]}"
+
+    if [[ "$src" = *'*'* ]]; then
 
         # If the source name contains '*', perform globbing.
-        mkdir -p $out/etc/$target
-        for fn in $source; do
-            ln -s "$fn" $out/etc/$target/
+        mkdir -p "$out/etc/$target"
+        for fn in $src; do
+            ln -s "$fn" "$out/etc/$target/"
         done
 
     else
 
-        mkdir -p $out/etc/$(dirname $target)
-        if ! [ -e $out/etc/$target ]; then
-            ln -s $source $out/etc/$target
+        mkdir -p "$out/etc/$(dirname "$target")"
+        if ! [ -e "$out/etc/$target" ]; then
+            ln -s "$src" "$out/etc/$target"
         else
-            echo "duplicate entry $target -> $source"
-            if test "$(readlink $out/etc/$target)" != "$source"; then
-                echo "mismatched duplicate entry $(readlink $out/etc/$target) <-> $source"
-                exit 1
+            echo "duplicate entry $target -> $src"
+            if [ "$(readlink "$out/etc/$target")" != "$src" ]; then
+                echo "mismatched duplicate entry $(readlink "$out/etc/$target") <-> $src"
+                ret=1
+                continue
             fi
         fi
 
-        if test "${modes_[$i]}" != symlink; then
-            echo "${modes_[$i]}"  > $out/etc/$target.mode
-            echo "${users_[$i]}"  > $out/etc/$target.uid
-            echo "${groups_[$i]}" > $out/etc/$target.gid
+        if [ "${mode}" != symlink ]; then
+            echo "${mode}" > "$out/etc/$target.mode"
+            echo "${user}" > "$out/etc/$target.uid"
+            echo "${group}" > "$out/etc/$target.gid"
         fi
-
     fi
 done
+
+exit "${ret}"
