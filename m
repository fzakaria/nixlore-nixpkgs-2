From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: use named ref
Date: Fri, 23 Jul 2021 02:51:23 +0000
Message-ID: <131160.patch.6a793a5276b2@nixpkgs.nixlore.dev>
In-Reply-To: <131160@nixpkgs.nixlore.dev>
References: <131160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131160/commits/6a793a5276b234dd526ad1f07788c226ea22bdeb
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/bintools-wrapper/ld-wrapper.sh |  3 ++-
 pkgs/build-support/cc-wrapper/cc-wrapper.sh       |  3 ++-
 pkgs/build-support/cc-wrapper/gnat-wrapper.sh     |  3 ++-
 pkgs/build-support/wrapper-common/utils.bash      | 11 ++++-------
 4 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
index 2f96480f80c1..fa0b3661900c 100644
--- a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
+++ b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
@@ -22,7 +22,8 @@ fi
 
 
 # Optionally filter out paths not refering to the store.
-expandResponseParams "$@"
+declare -a params=( "$@" )
+expandResponseParams params
 
 # NIX_LINK_TYPE is set if ld has been called through our cc wrapper. We take
 # advantage of this to avoid both recalculating it, and also repeating other
diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
index aa25de336418..f66b86bace4f 100644
--- a/pkgs/build-support/cc-wrapper/cc-wrapper.sh
+++ b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
@@ -30,7 +30,8 @@ cxxInclude=1
 cxxLibrary=1
 cInclude=1
 
-expandResponseParams "$@"
+declare -a params=( "$@" )
+expandResponseParams params
 linkType=$(checkLinkType "$@")
 
 declare -i n=0
diff --git a/pkgs/build-support/cc-wrapper/gnat-wrapper.sh b/pkgs/build-support/cc-wrapper/gnat-wrapper.sh
index 5714b228c595..9e6dd75a2400 100644
--- a/pkgs/build-support/cc-wrapper/gnat-wrapper.sh
+++ b/pkgs/build-support/cc-wrapper/gnat-wrapper.sh
@@ -37,7 +37,8 @@ dontLink=0
 nonFlagArgs=0
 # shellcheck disable=SC2193
 
-expandResponseParams "$@"
+declare -a params=( "$@" )
+expandResponseParams params
 declare -i n=0
 nParams=${#params[@]}
 while (( "$n" < "$nParams" )); do
diff --git a/pkgs/build-support/wrapper-common/utils.bash b/pkgs/build-support/wrapper-common/utils.bash
index cb3552ebc54b..79c4e88d0120 100644
--- a/pkgs/build-support/wrapper-common/utils.bash
+++ b/pkgs/build-support/wrapper-common/utils.bash
@@ -114,16 +114,13 @@ badPath() {
 }
 
 expandResponseParams() {
-    declare -ga params=("$@")
+    declare -n paramsRef=$1
     local arg
-    for arg in "$@"; do
+    for arg in "${paramsRef[@]}"; do
         if [[ "$arg" == @* ]]; then
             # phase separation makes this look useless
-            # shellcheck disable=SC2157
-            if [ -x "@expandResponseParams@" ]; then
-                # params is used by caller
-                #shellcheck disable=SC2034
-                readarray -d '' params < <("@expandResponseParams@" "$@")
+            if [[ -x "@expandResponseParams@" ]]; then
+                paramsRef+=( "@expandResponseParams@" )
                 return 0
             fi
         fi
