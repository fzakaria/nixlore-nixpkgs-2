From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] wrapper-common: filterRpathFlagsArray: init
Date: Wed, 07 Sep 2022 13:00:41 +0000
Message-ID: <190126.patch.1a86bbc988c3@nixpkgs.nixlore.dev>
In-Reply-To: <190126@nixpkgs.nixlore.dev>
References: <190126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190126/commits/1a86bbc988c3979094f887f164baf85de29f4fea
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/wrapper-common/utils.bash | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/wrapper-common/utils.bash b/pkgs/build-support/wrapper-common/utils.bash
index f92755382163..b328ec79451e 100644
--- a/pkgs/build-support/wrapper-common/utils.bash
+++ b/pkgs/build-support/wrapper-common/utils.bash
@@ -144,7 +144,8 @@ checkLinkType() {
 }
 
 # When building static-pie executables we cannot have rpath
-# set. At least glibc requires rpath to be empty
+# set. At least glibc requires rpath to be empty.
+# Deprecated in favor of filterRpathFlagsArray.
 filterRpathFlags() {
     local linkType=$1 ret i
     shift
@@ -165,6 +166,23 @@ filterRpathFlags() {
     echo "${ret[@]}"
 }
 
+# Array version of filterRpathFlags.
+# Preserve whitespace in strings.
+filterRpathFlagsArray() {
+    local linkType="$2"
+    [[ "$linkType" != "static-pie" ]] && return
+    local arrayName="$1" array i
+    typeset -n array=$arrayName
+    local L=${#array[@]}
+    for (( i=0; i<L; i++ )); do
+        [ "${array[$i]}" != '-rpath' ] && continue
+        unset -v 'array[$i]'
+        : $((i++))
+        unset -v 'array[$i]'
+    done
+    array=("${array[@]}") # fix indices in numeric array
+}
+
 # backslash-escape a string.
 escapeString() {
     printf '%q' "$1"
