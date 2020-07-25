From: "Xavier Zwirtz" <me@xavierzwirtz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nixos-rebuild.sh: Add --path-to-built-config
Date: Sat, 25 Jul 2020 22:51:25 +0000
Message-ID: <93863.patch.d52ce5f70a2c@nixpkgs.nixlore.dev>
In-Reply-To: <93863@nixpkgs.nixlore.dev>
References: <93863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93863/commits/d52ce5f70a2c64fd3261cf5e91512c7612f0acab
X-GitHub-Login: xavierzwirtz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added --path-to-built-config option to nixos-rebuild.sh to allow for
building the system config manually, and then switching to it.
---
 nixos/doc/manual/man-nixos-rebuild.xml        | 15 +++++++++++++++
 .../modules/installer/tools/nixos-rebuild.sh  | 19 ++++++++++++-------
 2 files changed, 27 insertions(+), 7 deletions(-)

diff --git a/nixos/doc/manual/man-nixos-rebuild.xml b/nixos/doc/manual/man-nixos-rebuild.xml
index 7dab5c69dfb5..7bf21fff8e28 100644
--- a/nixos/doc/manual/man-nixos-rebuild.xml
+++ b/nixos/doc/manual/man-nixos-rebuild.xml
@@ -83,6 +83,10 @@
     <option>--flake</option> <replaceable>flake-uri</replaceable>
    </arg>
 
+   <arg>
+    <option>--path-to-built-config</option> <replaceable>path-to-built-config</replaceable>
+   </arg>
+
    <sbr />
 
    <arg>
@@ -536,6 +540,17 @@
     </listitem>
    </varlistentry>
 
+   <varlistentry>
+    <term>
+     <option>--path-to-built-config</option> <replaceable>path-to-built-config</replaceable>
+    </term>
+    <listitem>
+     <para>
+      Switch the NixOS system to the specified already built system config.
+     </para>
+    </listitem>
+   </varlistentry>
+
   </variablelist>
 
   <para>
diff --git a/nixos/modules/installer/tools/nixos-rebuild.sh b/nixos/modules/installer/tools/nixos-rebuild.sh
index ad40fd2811dc..b290009f2dfa 100644
--- a/nixos/modules/installer/tools/nixos-rebuild.sh
+++ b/nixos/modules/installer/tools/nixos-rebuild.sh
@@ -103,6 +103,10 @@ while [ "$#" -gt 0 ]; do
         flakeFlags=(--experimental-features 'nix-command flakes')
         shift 1
         ;;
+      --path-to-built-config)
+        pathToConfig="$1"
+        shift 1
+        ;;
       --recreate-lock-file|--no-update-lock-file|--no-write-lock-file|--no-registries|--commit-lock-file)
         lockFlags+=("$i")
         ;;
@@ -417,13 +421,14 @@ fi
 if [ -z "$rollback" ]; then
     echo "building the system configuration..." >&2
     if [ "$action" = switch -o "$action" = boot ]; then
-        if [[ -z $flake ]]; then
-            pathToConfig="$(nixBuild '<nixpkgs/nixos>' --no-out-link -A system "${extraBuildFlags[@]}")"
-        else
-            outLink=$tmpDir/result
-            nix "${flakeFlags[@]}" build "$flake#$flakeAttr.config.system.build.toplevel" \
-              "${extraBuildFlags[@]}" "${lockFlags[@]}" --out-link $outLink
-            pathToConfig="$(readlink -f $outLink)"
+        if [ -z "$pathToConfig" ]; then
+            if [[ -z $flake ]]; then
+                pathToConfig="$(nixBuild '<nixpkgs/nixos>' --no-out-link -A system "${extraBuildFlags[@]}")"
+            else
+                outLink=$tmpDir/result
+                nix "${flakeFlags[@]}" build "$flake#$flakeAttr.config.system.build.toplevel" \
+                  "${extraBuildFlags[@]}" "${lockFlags[@]}" --out-link $outLink
+                pathToConfig="$(readlink -f $outLink)"
         fi
         copyToTarget "$pathToConfig"
         targetHostCmd nix-env -p "$profile" --set "$pathToConfig"
