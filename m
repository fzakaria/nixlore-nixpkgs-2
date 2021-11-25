From: "Victor Engmark" <vengmark@linz.govt.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] lib/tests: Remove redundant semicolons
Date: Thu, 25 Nov 2021 20:41:30 +0000
Message-ID: <147412.patch.04223a0d436f@nixpkgs.nixlore.dev>
In-Reply-To: <147412@nixpkgs.nixlore.dev>
References: <147412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147412/commits/04223a0d436f91f3205e901d2d2ffed2f9afbbf6
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 92740f92a16a..bcaa0d3ae18d 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -13,14 +13,14 @@ fail=0
 
 evalConfig() {
     local attr=$1
-    shift;
+    shift
     local script="import ./default.nix { modules = [ $@ ];}"
     nix-instantiate --timeout 1 -E "$script" -A "$attr" --eval-only --show-trace --read-write-mode
 }
 
 reportFailure() {
     local attr=$1
-    shift;
+    shift
     local script="import ./default.nix { modules = [ $@ ];}"
     echo 2>&1 "$ nix-instantiate -E '$script' -A '$attr' --eval-only"
     evalConfig "$attr" "$@"
@@ -29,10 +29,10 @@ reportFailure() {
 
 checkConfigOutput() {
     local outputContains=$1
-    shift;
+    shift
     if evalConfig "$@" 2>/dev/null | grep --silent "$outputContains" ; then
         pass=$((pass + 1))
-        return 0;
+        return 0
     else
         echo 2>&1 "error: Expected result matching '$outputContains', while evaluating"
         reportFailure "$@"
@@ -43,7 +43,7 @@ checkConfigOutput() {
 checkConfigError() {
     local errorContains=$1
     local err=""
-    shift;
+    shift
     if err="$(evalConfig "$@" 2>&1 >/dev/null)"; then
         echo 2>&1 "error: Expected error code, got exit code 0, while evaluating"
         reportFailure "$@"
@@ -51,7 +51,7 @@ checkConfigError() {
     else
         if echo "$err" | grep -zP --silent "$errorContains" ; then
             pass=$((pass + 1))
-            return 0;
+            return 0
         else
             echo 2>&1 "error: Expected error matching '$errorContains', while evaluating"
             reportFailure "$@"
