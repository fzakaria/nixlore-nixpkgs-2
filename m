From: "Andreas" <hamburger1984@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Properly fetch *.mirrorlist files even if contained in subfolders
Date: Mon, 23 Nov 2020 16:41:56 +0000
Message-ID: <104684.patch.64d42bb2c1d3@nixpkgs.nixlore.dev>
In-Reply-To: <104684@nixpkgs.nixlore.dev>
References: <104684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104684/commits/64d42bb2c1d3dde200a51e4a6f57cc8b740cde14
X-GitHub-Login: hamburger1984
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/fetch-kde-qt.sh | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/maintainers/scripts/fetch-kde-qt.sh b/maintainers/scripts/fetch-kde-qt.sh
index 421eb49488e3..3b219eddf199 100755
--- a/maintainers/scripts/fetch-kde-qt.sh
+++ b/maintainers/scripts/fetch-kde-qt.sh
@@ -24,19 +24,22 @@ wget -nH -r -c --no-parent "${WGET_ARGS[@]}" -A '*.tar.xz.sig' -A '*.tar.xz.mirr
 # Delete *.mirrorlist (they were only needed to find *.sha256 files)
 find -type f -name '*.mirrorlist' -delete
 
+# we need the host to properly construct urls for 'manual' mirrorlist fetching for kde
+host=$(echo ${WGET_ARGS[@]} | cut -d/ -f1-3)
+
 csv=$(mktemp)
 # KDE sig files
 find . -type f -name '*.sig' | while read src; do
     filename="${src##*/}"
     filename="${filename%.sig}"
+    path=$(dirname ${src:2})
     mirrorlistFile="${filename}.mirrorlist"
-    wget -c "${WGET_ARGS[@]}${mirrorlistFile}"
+    wget -c "${host}/${path}/${mirrorlistFile}"
     # "parsing" html - this seems wrong, but could not find sha256 sums anywhere else for kde archives
     sha256=$(gawk -F "</*tr>|</*td>|<td style=\"[^\"]*\">" "/SHA256/ { print \$5 }" $mirrorlistFile)
     nameVersion="${filename%.tar.*}"
     name=$(echo "$nameVersion" | sed -e 's,-[[:digit:]].*,,' | sed -e 's,-opensource-src$,,' | sed -e 's,-everywhere-src$,,')
     version=$(echo "$nameVersion" | sed -e 's,^\([[:alpha:]][[:alnum:]]*-\)\+,,')
-    path=$(dirname ${src:2})
     echo "$name,$version,$sha256,$filename,$path" >>$csv
 done
 
