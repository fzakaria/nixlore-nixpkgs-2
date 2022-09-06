From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] stdenv: encodeWhitespaceFileURL NIX_LDFLAGS
Date: Tue, 06 Sep 2022 19:39:36 +0000
Message-ID: <190044.patch.ba6834e1e94f@nixpkgs.nixlore.dev>
In-Reply-To: <190044@nixpkgs.nixlore.dev>
References: <190044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190044/commits/ba6834e1e94f5efe314d49937dff91c1380d8f74
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/setup.sh | 26 +++++++++++++++++++++++---
 1 file changed, 23 insertions(+), 3 deletions(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 0ba8d1018233..8e1f07fb9197 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -174,17 +174,37 @@ addToSearchPath() {
     addToSearchPathWithCustomDelimiter ":" "$@"
 }
 
+# same as in pkgs/build-support/wrapper-common/utils.bash
+_encodeURLWhitespace() {
+    local LC_ALL=C
+    local c h i n=${#1}
+    for ((i=0;i<n;i++)); do
+        c="${1:i:1}"; printf -v h '%02X' "'$c"
+        case $h in
+            09|0A|0D|20|25) printf '%%%s' $h ;;
+            *) printf '%s' "$c" ;;
+        esac
+    done
+}
+
+# same as in pkgs/build-support/wrapper-common/utils.bash
+_encodeWhitespaceFileURL() {
+    local LC_ALL=C
+    local r="$(_encodeURLWhitespace "$1")"
+    if [ ${#1} = ${#r} ]; then echo "$1"; else echo "file:$r"; fi
+}
+
 # Add $1/lib* into rpaths.
 # The function is used in multiple-outputs.sh hook,
 # so it is defined here but tried after the hook.
 _addRpathPrefix() {
     if [ "${NIX_NO_SELF_RPATH:-0}" != 1 ]; then
-        export NIX_LDFLAGS="-rpath $1/lib ${NIX_LDFLAGS-}"
+        export NIX_LDFLAGS="-rpath $(_encodeWhitespaceFileURL "$1/lib") ${NIX_LDFLAGS-}"
         if [ -n "${NIX_LIB64_IN_SELF_RPATH:-}" ]; then
-            export NIX_LDFLAGS="-rpath $1/lib64 ${NIX_LDFLAGS-}"
+            export NIX_LDFLAGS="-rpath $(_encodeWhitespaceFileURL "$1/lib64") ${NIX_LDFLAGS-}"
         fi
         if [ -n "${NIX_LIB32_IN_SELF_RPATH:-}" ]; then
-            export NIX_LDFLAGS="-rpath $1/lib32 ${NIX_LDFLAGS-}"
+            export NIX_LDFLAGS="-rpath $(_encodeWhitespaceFileURL "$1/lib32") ${NIX_LDFLAGS-}"
         fi
     fi
 }
