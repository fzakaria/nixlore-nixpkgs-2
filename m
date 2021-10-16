From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fetch-kde-qt.sh: fix script for kde pkgs
Date: Sat, 16 Oct 2021 13:16:43 +0000
Message-ID: <141876.patch.c0329a2010eb@nixpkgs.nixlore.dev>
In-Reply-To: <141876@nixpkgs.nixlore.dev>
References: <141876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141876/commits/c0329a2010eb3855270fe8016b92465c6ace2f80
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/fetch-kde-qt.sh           | 98 +++++++++++++++----
 pkgs/applications/kde/fetch.sh                |  2 +-
 pkgs/applications/plasma-mobile/fetch.sh      |  2 +-
 pkgs/desktops/plasma-5/fetch.sh               |  2 +-
 .../libraries/kde-frameworks/fetch.sh         |  2 +-
 pkgs/development/libraries/qt-5/5.12/fetch.sh |  3 +-
 pkgs/development/libraries/qt-5/5.14/fetch.sh |  3 +-
 pkgs/development/libraries/qt-5/5.15/fetch.sh |  3 +-
 8 files changed, 85 insertions(+), 30 deletions(-)

diff --git a/maintainers/scripts/fetch-kde-qt.sh b/maintainers/scripts/fetch-kde-qt.sh
index 11e2c062d4a5..45823cc88018 100755
--- a/maintainers/scripts/fetch-kde-qt.sh
+++ b/maintainers/scripts/fetch-kde-qt.sh
@@ -2,39 +2,95 @@
 #! nix-shell -i bash -p coreutils findutils gnused nix wget
 
 set -efuo pipefail
+export LC_COLLATE=C # fix sort order
 
-SRCS=
-if [ -d "$1" ]; then
-    SRCS="$(pwd)/$1/srcs.nix"
-    . "$1/fetch.sh"
-else
-    SRCS="$(pwd)/$(dirname $1)/srcs.nix"
-    . "$1"
+# you can override this function in fetch.sh
+function PARSE_INDEX() {
+    cat "$1" | grep -o -E '\shref="[^"]+\.tar\.xz"' | cut -d'"' -f2 | sort | uniq
+}
+
+echo "$1" | grep '^pkgs/' >/dev/null || {
+    echo "error: path argument must start with pkgs/"
+    exit 1
+}
+
+basedirrel="$1"
+basedir="$(readlink -f "$basedirrel")" # resolve absolute path
+if ! [ -d "$basedir" ]; then
+    basedir="$(dirname "$basedir")"
 fi
 
-tmp=$(mktemp -d)
+pkgname=$(basename "$basedir")
+fetchfile="$basedir/fetch.sh"
+SRCS="$basedir/srcs.nix"
+srcsrel="$basedirrel/srcs.nix"
+
+# minimize diff. old hashes are base16
+# TODO remove this in future
+outputbase32=true
+if (echo "$basedirrel" | grep -E '^pkgs/development/libraries/qt-5/5\.(14|15)/?$' >/dev/null)
+then outputbase32=false; fi
+
+. "$fetchfile"
+
+echo "$BASE_URL" >/dev/null # throws 'unbound variable' when BASE_URL is not defined
+
+tmptpl=tmp.fetch-kde-qt.$pkgname.XXXXXXXXXX
+
+tmp=$(mktemp -d $tmptpl)
 pushd $tmp >/dev/null
+echo "tempdir is $tmp"
 
-# use mirrorlist files to get sha256 sums
-# patch WGET_ARGS from nixpkgs/pkgs/development/libraries/qt-6/6.2/fetch.sh etc
-[ "${WGET_ARGS[-1]}" = '*.tar.xz' ] && WGET_ARGS[-1]='*.tar.xz.mirrorlist'
+wgetargs='--quiet'
 
-echo 'fetching mirrorlist files ...'
-echo wget -nH -r -c --no-parent "${WGET_ARGS[@]}"
+echo "fetching index.html from $BASE_URL"
+wget $wgetargs -O 'index.html' "$BASE_URL"
 
-wget -nH -r -c --no-parent "${WGET_ARGS[@]}" >/dev/null
+echo 'parsing index.html'
+filelist="$(PARSE_INDEX 'index.html')"
+filecount=$(echo -n "$filelist" | wc -l)
 
-csv=$(mktemp)
-find . -type f -name '*.mirrorlist' | while read mirrorlist; do
-    src="${mirrorlist%.*}" # remove extension
+if [ "$filecount" = '0' ]
+then
+    echo "error: no files parsed from $tmp/index.html"
+    exit 1
+fi
+
+if false; then
+# debug
+echo "getting file sizes ..."
+totalsize=0
+while read file
+do
+    size=$(curl -I -L -s "$BASE_URL/$file" | grep -i Content-Length | cut -d' ' -f2 | tr -d '\r')
+    printf "size %10i %s\n" "$size" "$file"
+    totalsize=$(expr "$totalsize" + "$size")
+done <<<"$filelist"
+echo "total size: $totalsize byte"
+fi
+
+# most time is spent here
+echo "fetching $filecount sha256 files ..."
+urllist="$(echo "$filelist" | while read file; do echo "$BASE_URL/$file.sha256"; done)"
+echo "$urllist" | xargs wget $wgetargs -nH -r -c --no-parent
+# wget -r: keep directory structure
+
+csv=$(mktemp $tmptpl.csv)
+find . -type f -name '*.sha256' | while read sha256file; do
+    src="${sha256file%.*}" # remove extension
+    sha256=$(cat $sha256file | cut -d' ' -f1) # base16
+    if $outputbase32; then
+        sha256=$(nix-hash --type sha256 --to-base32 $sha256)
+    fi
     # Sanitize file name
     filename=$(basename "$src" | tr '@' '_')
     nameVersion="${filename%.tar.*}"
     name=$(echo "$nameVersion" | sed -e 's,-[[:digit:]].*,,' | sed -e 's,-opensource-src$,,' | sed -e 's,-everywhere-src$,,')
     version=$(echo "$nameVersion" | sed -e 's,^\([[:alpha:]][[:alnum:]]*-\)\+,,')
-    echo "$name,$version,$src,$filename,$mirrorlist" >>$csv
+    echo "$name,$version,$src,$filename,$sha256" >>$csv
 done
 
+echo "writing output"
 cat >"$SRCS" <<EOF
 # DO NOT EDIT! This file is generated automatically.
 # Command: $0 $@
@@ -48,9 +104,8 @@ gawk -F , "{ print \$1 }" $csv | sort | uniq | while read name; do
     latestVersion=$(echo "$versions" | sort -rV | head -n 1)
     src=$(gawk -F , "/^$name,$latestVersion,/ { print \$3 }" $csv)
     filename=$(gawk -F , "/^$name,$latestVersion,/ { print \$4 }" $csv)
-    mirrorlist=$(gawk -F , "/^$name,$latestVersion,/ { print \$5 }" $csv)
+    sha256=$(gawk -F , "/^$name,$latestVersion,/ { print \$5 }" $csv)
     url="${src:2}"
-    sha256=$(grep -F '>SHA-256 Hash<' "$mirrorlist" | sed -E 's|^.*<tt>([0-9a-f]{64})</tt>.*|\1|')
     cat >>"$SRCS" <<EOF
   $name = {
     version = "$latestVersion";
@@ -65,6 +120,9 @@ done
 
 echo "}" >>"$SRCS"
 
+echo "compare:"
+echo "git diff $srcsrel"
+
 popd >/dev/null
 rm -fr $tmp >/dev/null
 
diff --git a/pkgs/applications/kde/fetch.sh b/pkgs/applications/kde/fetch.sh
index 1d10789bccae..4c3bfedfc5aa 100644
--- a/pkgs/applications/kde/fetch.sh
+++ b/pkgs/applications/kde/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.kde.org/stable/release-service/21.08.1/src -A '*.tar.xz' )
+BASE_URL='https://download.kde.org/stable/release-service/21.08.1/src/'
diff --git a/pkgs/applications/plasma-mobile/fetch.sh b/pkgs/applications/plasma-mobile/fetch.sh
index 29a8e6b4c792..87dcb5713ee6 100644
--- a/pkgs/applications/plasma-mobile/fetch.sh
+++ b/pkgs/applications/plasma-mobile/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( http://download.kde.org/stable/plasma-mobile/21.05 -A '*.tar.xz' )
+BASE_URL='http://download.kde.org/stable/plasma-mobile/21.05/'
diff --git a/pkgs/desktops/plasma-5/fetch.sh b/pkgs/desktops/plasma-5/fetch.sh
index 5e9e799e2e7e..f31e2e5c78a3 100644
--- a/pkgs/desktops/plasma-5/fetch.sh
+++ b/pkgs/desktops/plasma-5/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.kde.org/stable/plasma/5.22.5/ -A '*.tar.xz' )
+BASE_URL='https://download.kde.org/stable/plasma/5.22.5/'
diff --git a/pkgs/development/libraries/kde-frameworks/fetch.sh b/pkgs/development/libraries/kde-frameworks/fetch.sh
index 05c89d25ce62..b61136a576c5 100644
--- a/pkgs/development/libraries/kde-frameworks/fetch.sh
+++ b/pkgs/development/libraries/kde-frameworks/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.kde.org/stable/frameworks/5.85/ -A '*.tar.xz' )
+BASE_URL='https://download.kde.org/stable/frameworks/5.85/'
diff --git a/pkgs/development/libraries/qt-5/5.12/fetch.sh b/pkgs/development/libraries/qt-5/5.12/fetch.sh
index 6d2cf551dd5b..3536c62bd8dd 100644
--- a/pkgs/development/libraries/qt-5/5.12/fetch.sh
+++ b/pkgs/development/libraries/qt-5/5.12/fetch.sh
@@ -1,2 +1 @@
-WGET_ARGS=( http://download.qt.io/official_releases/qt/5.12/5.12.10/submodules/ \
-            -A '*.tar.xz' )
+BASE_URL='http://download.qt.io/official_releases/qt/5.12/5.12.10/submodules/'
diff --git a/pkgs/development/libraries/qt-5/5.14/fetch.sh b/pkgs/development/libraries/qt-5/5.14/fetch.sh
index ca0073afbbb4..e84582764631 100644
--- a/pkgs/development/libraries/qt-5/5.14/fetch.sh
+++ b/pkgs/development/libraries/qt-5/5.14/fetch.sh
@@ -1,2 +1 @@
-WGET_ARGS=( https://download.qt.io/archive/qt/5.14/5.14.2/submodules/ \
-            -A '*.tar.xz' )
+BASE_URL='https://download.qt.io/archive/qt/5.14/5.14.2/submodules/'
diff --git a/pkgs/development/libraries/qt-5/5.15/fetch.sh b/pkgs/development/libraries/qt-5/5.15/fetch.sh
index 81ceb3ef77ea..b3b9b31089b6 100644
--- a/pkgs/development/libraries/qt-5/5.15/fetch.sh
+++ b/pkgs/development/libraries/qt-5/5.15/fetch.sh
@@ -1,2 +1 @@
-WGET_ARGS=( http://download.qt.io/official_releases/qt/5.15/5.15.2/submodules/ \
-            -A '*.tar.xz' )
+BASE_URL='http://download.qt.io/official_releases/qt/5.15/5.15.2/submodules/'
