From: "Andreas" <hamburger1984@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Ensure $1 was passed and points to a PATH or FILE
Date: Mon, 23 Nov 2020 16:41:57 +0000
Message-ID: <104684.patch.b83132da5dde@nixpkgs.nixlore.dev>
In-Reply-To: <104684@nixpkgs.nixlore.dev>
References: <104684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104684/commits/b83132da5dde1b0f56acbb343b7a831c6c0997d3
X-GitHub-Login: hamburger1984
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/fetch-kde-qt.sh | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/maintainers/scripts/fetch-kde-qt.sh b/maintainers/scripts/fetch-kde-qt.sh
index 3b219eddf199..19f925e7cf9c 100755
--- a/maintainers/scripts/fetch-kde-qt.sh
+++ b/maintainers/scripts/fetch-kde-qt.sh
@@ -3,13 +3,31 @@
 
 set -efuo pipefail
 
+print_usage() {
+    echo "Usage: $0 [PATH|FILE]"
+    echo "This file expects a file 'fetch.sh' containing"
+    echo "   WGET_ARGS=(<base url>)"
+    echo "in PATH or as a sibling of FILE. If fetches all *.tar.xz.(sig|mirrorlist|sha256) files"
+    echo "from <base url> and constructs a 'srcs.nix' file from them."
+    echo ""
+    echo "Sample invocation: $0 pkgs/development/libraries/kde-frameworks/"
+}
+
+if [ $# -eq 0 ]; then
+    print_usage
+    exit -2
+fi
+
 SRCS=
 if [ -d "$1" ]; then
     SRCS="$(pwd)/$1/srcs.nix"
     . "$1/fetch.sh"
-else
+elif [ -f "$1" ]; then
     SRCS="$(pwd)/$(dirname $1)/srcs.nix"
     . "$1"
+else
+    print_usage
+    exit -1
 fi
 
 tmp=$(mktemp -d)
@@ -88,3 +106,4 @@ popd >/dev/null
 rm -fr $tmp >/dev/null
 
 rm -f $csv >/dev/null
+
