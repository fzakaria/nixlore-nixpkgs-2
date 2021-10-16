From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] qt6: bugfix in split-build-install.import.sh
Date: Sat, 16 Oct 2021 14:45:38 +0000
Message-ID: <141883.patch.b5bd2afd3cfe@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/b5bd2afd3cfe9e88c71384ad6572f5531cb2eafc
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../qt-6/split-build-install.import.sh        | 19 +++++++------------
 1 file changed, 7 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/split-build-install.import.sh b/pkgs/development/libraries/qt-6/split-build-install.import.sh
index d5b8dc33b095..fa6e2ccc79e9 100644
--- a/pkgs/development/libraries/qt-6/split-build-install.import.sh
+++ b/pkgs/development/libraries/qt-6/split-build-install.import.sh
@@ -34,10 +34,9 @@ splitBuildInstallImport() {
   regexList=()
   isFirst=true
   for o in $outputs; do
-    k=${o}Hash
-    h=${!k}
-    if $isFirst; then isFirst=false; else regex+='|'; fi
-    regex="s,$outHash$suffixEscaped,$outHashNew$suffix,g"
+    a=${o}Hash
+    b=${o}HashNew
+    regex="s,${!a}$suffixEscaped,${!b}$suffix,g"
     echo "  $o: $regex"
     regexList+=("$regex")
   done
@@ -63,9 +62,7 @@ splitBuildInstallImport() {
     done
   )
 
-  # this is working
-  #if false; then
-  if true; then
+  if false; then
     # debug: verify patched output paths (slow)
     regex=".{50}("
     isFirst=true
@@ -82,9 +79,9 @@ splitBuildInstallImport() {
 
     grepResult="$(find /build -type f -not -path /build/env-vars -exec grep -HnEa "$regex" '{}' \;)"
     if [ -n "$grepResult" ]; then
-      echo "splitBuildInstallImport: fatal error: some hashes were not replaced:"
-      echo "$grepResult"
-      exit 1
+    echo "splitBuildInstallImport: fatal error: some hashes were not replaced:"
+    echo "$grepResult"
+    exit 1
     fi
 
     echo "splitBuildInstallImport: debug: diff cmake_install.cmake:"
@@ -92,6 +89,4 @@ splitBuildInstallImport() {
   fi
 
   cd /build/$sourceRoot/build
-
-  set -o xtrace
 }
