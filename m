From: "Michael Vogel" <michael.vogel@cts.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] refactor(patchDylib) Replace ripgrep with grep and sed
Date: Fri, 21 Jul 2023 10:25:01 +0000
Message-ID: <244648.patch.96636058993a@nixpkgs.nixlore.dev>
In-Reply-To: <244648@nixpkgs.nixlore.dev>
References: <244648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244648/commits/96636058993a7a8fd6424ceea1aa7c5415e91260
X-GitHub-Login: michaelCTS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They already exist in the stdenv
---
 pkgs/build-support/setup-hooks/patch-dylib.sh | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/patch-dylib.sh b/pkgs/build-support/setup-hooks/patch-dylib.sh
index 62f4e86efdca..e911a6319aa8 100644
--- a/pkgs/build-support/setup-hooks/patch-dylib.sh
+++ b/pkgs/build-support/setup-hooks/patch-dylib.sh
@@ -8,7 +8,7 @@
 # does not actually exist and can be found somewhere in /nix/store/XXX-lib/lib/b.dylib.
 #
 # Dependencies:
-#  - ripgrep
+#  - grep
 #  - sed (probably in the gnused package)
 #
 # Arguments:
@@ -22,13 +22,18 @@ function patchDylib(){
   install_name_tool -id $targetLib $targetLib
   # Get all dependent shared libs
   libs="$(otool -L $targetLib \
-          | rg -N '^\s+(?P<lib>.+)\s\(.+\)' -r '$lib' \
-          | rg --invert-match '^(/nix/store|/System)'
+          | sed --regexp-extended \
+                --expression='s|^\s+(.+)\s\(.+\)|\1|g' \
+          | grep --extended-regexp \
+                 --invert-match '^(/nix/store|/System)'
         )"
 
   for libDep in $libs ; do
     # Get the name of a lib dependency from an absolute path like /usr/lib/abc.dylib
-    libName=$(echo "$libDep" | rg '/.+/(?P<lib>.+)$' --replace '$lib')
+    libName=$(echo "$libDep" \
+        | sed --regexp-extended \
+              --expression='s|/.+/(.+)$|\1|g'
+    )
     libInNix=$(findFile $libName "$libraryPaths")
     if [[ -n "$libInNix" ]]
     then
@@ -42,7 +47,7 @@ function patchDylib(){
 # Finds a file in given list directories
 function findFile(){
   local file="$1"
-  local paths="$(echo "$2" | sed -e "s/:/\n/g")"
+  local paths="$(echo "$2" | sed -e "s|:|\n|g")"
   for path in $paths
   do
     if [[ -e "$path/$file" ]]
@@ -52,4 +57,3 @@ function findFile(){
     fi
   done
 }
-
