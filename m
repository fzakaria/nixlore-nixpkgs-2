From: "Andreas" <hamburger1984@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] Upgrade fetch-kde-qt.sh to support current layout of download.kde.org as well.
Date: Mon, 23 Nov 2020 16:41:54 +0000
Message-ID: <104684.patch.b7ab26ec110d@nixpkgs.nixlore.dev>
In-Reply-To: <104684@nixpkgs.nixlore.dev>
References: <104684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104684/commits/b7ab26ec110dd59c5adda5b90050f75f7544e98e
X-GitHub-Login: hamburger1984
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/fetch-kde-qt.sh | 45 ++++++++++++++++++++++++-----
 1 file changed, 37 insertions(+), 8 deletions(-)

diff --git a/maintainers/scripts/fetch-kde-qt.sh b/maintainers/scripts/fetch-kde-qt.sh
index c6c980dd0cb6..2a009aa0eb2f 100755
--- a/maintainers/scripts/fetch-kde-qt.sh
+++ b/maintainers/scripts/fetch-kde-qt.sh
@@ -14,19 +14,48 @@ fi
 
 tmp=$(mktemp -d)
 pushd $tmp >/dev/null
-wget -nH -r -c --no-parent "${WGET_ARGS[@]}" -A '*.tar.xz.sha256' -A '*.mirrorlist' >/dev/null
+wget -nH -r -c --no-parent "${WGET_ARGS[@]}" -A '*.tar.xz.sig' -A '*.tar.xz.mirrorlist' -A '*.tar.xz.sha256' >/dev/null
+# for KDE:
+#  > wget will just find *.sig files - we'll fetch *.mirrorlist files manually and extract sha256 sums from the content
+# for QT:
+#  > wget will "traverse" *.mirrorlist files to find *.sha256 files
+# Keep *.sig files and *.sha256 files only
+
+# Delete *.mirrorlist (they were only needed to find *.sha256 files)
 find -type f -name '*.mirrorlist' -delete
 
+#read -p "See current files in $(pwd)"
+
 csv=$(mktemp)
-find . -type f | while read src; do
-    # Sanitize file name
-    filename=$(gawk '{ print $2 }' "$src" | tr '@' '_')
+# KDE sig files
+find . -type f -name '*.sig' | while read src; do
+    filename="${src##*/}"
+    filename="${filename%.sig}"
+    mirrorlistFile="${filename}.mirrorlist"
+    wget -c "${WGET_ARGS[@]}${mirrorlistFile}"
+    # "parsing" html - this seems wrong, but could not find sha256 sums anywhere else for kde archives
+    sha256=$(gawk -F "</*tr>|</*td>|<td style=\"[^\"]*\">" "/SHA256/ { print \$5 }" $mirrorlistFile)
+    nameVersion="${filename%.tar.*}"
+    name=$(echo "$nameVersion" | sed -e 's,-[[:digit:]].*,,' | sed -e 's,-opensource-src$,,' | sed -e 's,-everywhere-src$,,')
+    version=$(echo "$nameVersion" | sed -e 's,^\([[:alpha:]][[:alnum:]]*-\)\+,,')
+    path=$(dirname ${src:2})
+    echo "$name,$version,$sha256,$filename,$path" >>$csv
+done
+
+# QT sha256 files
+find . -type f -name '*.sha256' | while read src; do
+    filename="${src##*/}"
+    filename="${filename%.sha256}"
+    sha256=$(gawk '{ print $1 }' "$src")
     nameVersion="${filename%.tar.*}"
     name=$(echo "$nameVersion" | sed -e 's,-[[:digit:]].*,,' | sed -e 's,-opensource-src$,,' | sed -e 's,-everywhere-src$,,')
     version=$(echo "$nameVersion" | sed -e 's,^\([[:alpha:]][[:alnum:]]*-\)\+,,')
-    echo "$name,$version,$src,$filename" >>$csv
+    path=$(dirname ${src:2})
+    echo "$name,$version,$sha256,$filename,$path" >>$csv
 done
 
+#read -p "See CSV in $csv"
+
 cat >"$SRCS" <<EOF
 # DO NOT EDIT! This file is generated automatically.
 # Command: $0 $@
@@ -38,10 +67,10 @@ EOF
 gawk -F , "{ print \$1 }" $csv | sort | uniq | while read name; do
     versions=$(gawk -F , "/^$name,/ { print \$2 }" $csv)
     latestVersion=$(echo "$versions" | sort -rV | head -n 1)
-    src=$(gawk -F , "/^$name,$latestVersion,/ { print \$3 }" $csv)
+    sha256=$(gawk -F , "/^$name,$latestVersion,/ { print \$3 }" $csv)
     filename=$(gawk -F , "/^$name,$latestVersion,/ { print \$4 }" $csv)
-    url="$(dirname "${src:2}")/$filename"
-    sha256=$(gawk '{ print $1 }' "$src")
+    path=$(gawk -F , "/^$name,$latestVersion,/ { print \$5 }" $csv)
+    url="$path/$filename"
     cat >>"$SRCS" <<EOF
   $name = {
     version = "$latestVersion";
