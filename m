From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] wrapper-common: encodeWhitespaceFileURL: init
Date: Tue, 06 Sep 2022 19:39:35 +0000
Message-ID: <190044.patch.b55f1a9dfda5@nixpkgs.nixlore.dev>
In-Reply-To: <190044@nixpkgs.nixlore.dev>
References: <190044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190044/commits/b55f1a9dfda5586bf5482478727646739777e2ca
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/wrapper-common/utils.bash | 43 ++++++++++++++++++++
 1 file changed, 43 insertions(+)

diff --git a/pkgs/build-support/wrapper-common/utils.bash b/pkgs/build-support/wrapper-common/utils.bash
index 0afccadf3384..3c9c0717712b 100644
--- a/pkgs/build-support/wrapper-common/utils.bash
+++ b/pkgs/build-support/wrapper-common/utils.bash
@@ -164,3 +164,46 @@ filterRpathFlags() {
     fi
     echo "${ret[@]}"
 }
+
+# LC_ALL=C # unicode: handle bytes, not characters
+
+# whitespace: tab newline return space
+encodeURLWhitespace() {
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
+decodeURLWhitespace() {
+    local LC_ALL=C
+    local c h i n=${#1} e
+    e='echo "decodeURLWhitespace: error in escape ${1:i}'
+    e+=' at index $i of $((n-1)) in $1" >&2; return 1'
+    for ((i=0;i<n;i++)); do
+        c="${1:i:1}"
+        if [[ "$c" != % ]]; then echo -n "$c"; continue; fi
+        ((i+3>n)) && eval "$e"
+        : $((i++)); h="${1:i:2}"; : $((i++))
+        case "$h" in
+            09|0A|0D|20|25|0a|0d) echo -n -e "\\x$h" ;;
+            *) echo -n "%$h" ;;
+        esac
+    done
+}
+
+encodeWhitespaceFileURL() {
+    local LC_ALL=C
+    local r="$(encodeURLWhitespace "$1")"
+    if [ ${#1} = ${#r} ]; then echo "$1"; else echo "file:$r"; fi
+}
+
+decodeWhitespaceFileURL() {
+    local LC_ALL=C
+    if [[ "${1:0:5}" != file: ]]; then echo "$1"; else decodeURLWhitespace "${1:5}"; fi
+}
