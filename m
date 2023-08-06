From: "chayleaf" <chayleaf-git@pavluk.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] cmake: make check-pc-files hook also check .cmake files
Date: Sun, 06 Aug 2023 07:30:41 +0000
Message-ID: <247474.patch.9d894ec8c7b2@nixpkgs.nixlore.dev>
In-Reply-To: <247474@nixpkgs.nixlore.dev>
References: <247474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247474/commits/9d894ec8c7b2af849a75e1ad5d7b1a60ef4133b1
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cmake/check-improper-prefix-hook.sh        | 18 ++++++++++++++++++
 .../cmake/check-pc-files-hook.sh               | 18 ------------------
 .../tools/build-managers/cmake/default.nix     |  2 +-
 3 files changed, 19 insertions(+), 19 deletions(-)
 create mode 100644 pkgs/development/tools/build-managers/cmake/check-improper-prefix-hook.sh
 delete mode 100644 pkgs/development/tools/build-managers/cmake/check-pc-files-hook.sh

diff --git a/pkgs/development/tools/build-managers/cmake/check-improper-prefix-hook.sh b/pkgs/development/tools/build-managers/cmake/check-improper-prefix-hook.sh
new file mode 100644
index 000000000000..1216bfbf6e95
--- /dev/null
+++ b/pkgs/development/tools/build-managers/cmake/check-improper-prefix-hook.sh
@@ -0,0 +1,18 @@
+cmakeImproperPrefixUsageCheckPhase() {
+    while IFS= read -rd $'\0' file; do
+        grepout=$(grep --line-number '}//nix/store' "$file" || true)
+        if [ -n "$grepout" ]; then
+            {
+            echo "cmakeImproperPrefixUsageCheckPhase: Broken paths found in: $file"
+            echo "The following lines have issues (specifically '//' in paths)."
+            echo "$grepout"
+            echo "It is very likely that paths are being joined improperly."
+            echo 'ex: "${prefix}/@CMAKE_INSTALL_LIBDIR@" should be "@CMAKE_INSTALL_FULL_LIBDIR@"'
+            echo "Please see https://github.com/NixOS/nixpkgs/issues/144170 for more details."
+            exit 1
+            } 1>&2
+        fi
+    done < <(find "${!outputDev}" -regextype posix-extended -iregex '.*\.(pc|cmake)' -print0)
+}
+
+postFixupHooks+=(cmakeImproperPrefixUsageCheckPhase)
diff --git a/pkgs/development/tools/build-managers/cmake/check-pc-files-hook.sh b/pkgs/development/tools/build-managers/cmake/check-pc-files-hook.sh
deleted file mode 100644
index 94d1b7b53556..000000000000
--- a/pkgs/development/tools/build-managers/cmake/check-pc-files-hook.sh
+++ /dev/null
@@ -1,18 +0,0 @@
-cmakePcfileCheckPhase() {
-    while IFS= read -rd $'\0' file; do
-        grepout=$(grep --line-number '}//nix/store' "$file" || true)
-        if [ -n "$grepout" ]; then
-            {
-            echo "Broken paths found in a .pc file! $file"
-            echo "The following lines have issues (specifically '//' in paths)."
-            echo "$grepout"
-            echo "It is very likely that paths are being joined improperly."
-            echo 'ex: "${prefix}/@CMAKE_INSTALL_LIBDIR@" should be "@CMAKE_INSTALL_FULL_LIBDIR@"'
-            echo "Please see https://github.com/NixOS/nixpkgs/issues/144170 for more details."
-            exit 1
-            } 1>&2
-        fi
-    done < <(find "${!outputDev}" -iname "*.pc" -print0)
-}
-
-postFixupHooks+=(cmakePcfileCheckPhase)
diff --git a/pkgs/development/tools/build-managers/cmake/default.nix b/pkgs/development/tools/build-managers/cmake/default.nix
index 00715130a000..8022cee910c8 100644
--- a/pkgs/development/tools/build-managers/cmake/default.nix
+++ b/pkgs/development/tools/build-managers/cmake/default.nix
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   setupHooks = [
     ./setup-hook.sh
-    ./check-pc-files-hook.sh
+    ./check-improper-prefix-hook.sh
   ];
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
