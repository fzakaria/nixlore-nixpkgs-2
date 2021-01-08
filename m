From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/etc: pass data via json to the build to avoid whitespace issues
Date: Fri, 08 Jan 2021 15:54:59 +0000
Message-ID: <108779.patch.db0248c47bc9@nixpkgs.nixlore.dev>
In-Reply-To: <108779@nixpkgs.nixlore.dev>
References: <108779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108779/commits/db0248c47bc9f2d8ef531985cf35118968d43e62
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd.nix |  2 +-
 nixos/modules/system/etc/etc.nix      |  9 ++----
 nixos/modules/system/etc/make-etc.sh  | 41 +++++++++++++--------------
 3 files changed, 23 insertions(+), 29 deletions(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index cbf9e7b49d36..a0c2be83fee7 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -1039,7 +1039,7 @@ in
           done
         '' + concatMapStrings (name: optionalString (hasPrefix "tmpfiles.d/" name) ''
           rm -f $out/${removePrefix "tmpfiles.d/" name}
-        '') config.system.build.etc.targets;
+        '') config.system.build.etc.passthru.targets;
       }) + "/*";
 
       "systemd/system-generators" = { source = hooks "generators" cfg.generators; };
diff --git a/nixos/modules/system/etc/etc.nix b/nixos/modules/system/etc/etc.nix
index 7478e3e80717..f1e4cf854bbf 100644
--- a/nixos/modules/system/etc/etc.nix
+++ b/nixos/modules/system/etc/etc.nix
@@ -12,16 +12,13 @@ let
     name = "etc";
 
     builder = ./make-etc.sh;
+    nativeBuildInputs = [ pkgs.jq ];
 
     preferLocalBuild = true;
     allowSubstitutes = false;
 
-    /* !!! Use toXML. */
-    sources = map (x: x.source) etc';
-    targets = map (x: x.target) etc';
-    modes = map (x: x.mode) etc';
-    users  = map (x: x.user) etc';
-    groups  = map (x: x.group) etc';
+    data = pkgs.writeText "etc-data" (lib.generators.toJSON {} etc');
+    passthru.targets = map (x: x.target) etc';
   };
 
 in
diff --git a/nixos/modules/system/etc/make-etc.sh b/nixos/modules/system/etc/make-etc.sh
index aabfb5e88a65..c570ea48dcde 100644
--- a/nixos/modules/system/etc/make-etc.sh
+++ b/nixos/modules/system/etc/make-etc.sh
@@ -2,43 +2,40 @@ source $stdenv/setup
 
 mkdir -p $out/etc
 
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
+readarray -t items < <(jq -c '.[]' < "$data")
+
+for item in "${items[@]}"; do
+    source="$(jq -nr '$item.source' --argjson item "$item")"
+    target="$(jq -nr '$item.target' --argjson item "$item")"
+    mode="$(jq -nr '$item.mode' --argjson item "$item")"
+    user="$(jq -nr '$item.user' --argjson item "$item")"
+    group="$(jq -nr '$item.group' --argjson item "$item")"
 
     if [[ "$source" =~ '*' ]]; then
 
         # If the source name contains '*', perform globbing.
-        mkdir -p $out/etc/$target
+        mkdir -p "$out/etc/$target"
         for fn in $source; do
-            ln -s "$fn" $out/etc/$target/
+            ln -s "$fn" "$out/etc/$target/"
         done
 
     else
 
-        mkdir -p $out/etc/$(dirname $target)
-        if ! [ -e $out/etc/$target ]; then
-            ln -s $source $out/etc/$target
+        mkdir -p $out/etc/$(dirname "$target")
+        if ! [ -e $out/etc/"$target" ]; then
+            ln -s "$source" "$out/etc/$target"
         else
             echo "duplicate entry $target -> $source"
-            if test "$(readlink $out/etc/$target)" != "$source"; then
-                echo "mismatched duplicate entry $(readlink $out/etc/$target) <-> $source"
+            if test "$(readlink "$out/etc/$target")" != "$source"; then
+                echo "mismatched duplicate entry $(readlink "$out/etc/$target") <-> $source"
                 exit 1
             fi
         fi
 
-        if test "${modes_[$i]}" != symlink; then
-            echo "${modes_[$i]}"  > $out/etc/$target.mode
-            echo "${users_[$i]}"  > $out/etc/$target.uid
-            echo "${groups_[$i]}" > $out/etc/$target.gid
+        if test "$mode" != symlink; then
+            echo "$mode"  > "$out/etc/$target.mode"
+            echo "$user"  > "$out/etc/$target.uid"
+            echo "$group" > "$out/etc/$target.gid"
         fi
 
     fi
