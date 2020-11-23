From: "Andreas" <hamburger1984@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Remove commented stuff from debugging
Date: Mon, 23 Nov 2020 16:41:55 +0000
Message-ID: <104684.patch.bd3f987a54c6@nixpkgs.nixlore.dev>
In-Reply-To: <104684@nixpkgs.nixlore.dev>
References: <104684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104684/commits/bd3f987a54c6db17b1f1f0735ef96a2402308fe7
X-GitHub-Login: hamburger1984
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/fetch-kde-qt.sh | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/maintainers/scripts/fetch-kde-qt.sh b/maintainers/scripts/fetch-kde-qt.sh
index 2a009aa0eb2f..421eb49488e3 100755
--- a/maintainers/scripts/fetch-kde-qt.sh
+++ b/maintainers/scripts/fetch-kde-qt.sh
@@ -24,8 +24,6 @@ wget -nH -r -c --no-parent "${WGET_ARGS[@]}" -A '*.tar.xz.sig' -A '*.tar.xz.mirr
 # Delete *.mirrorlist (they were only needed to find *.sha256 files)
 find -type f -name '*.mirrorlist' -delete
 
-#read -p "See current files in $(pwd)"
-
 csv=$(mktemp)
 # KDE sig files
 find . -type f -name '*.sig' | while read src; do
@@ -54,8 +52,6 @@ find . -type f -name '*.sha256' | while read src; do
     echo "$name,$version,$sha256,$filename,$path" >>$csv
 done
 
-#read -p "See CSV in $csv"
-
 cat >"$SRCS" <<EOF
 # DO NOT EDIT! This file is generated automatically.
 # Command: $0 $@
