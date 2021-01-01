From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stdenv/setup.sh: use read -d to get EOF
Date: Fri, 01 Jan 2021 06:15:41 +0000
Message-ID: <108101.patch.5df323e12c53@nixpkgs.nixlore.dev>
In-Reply-To: <108101@nixpkgs.nixlore.dev>
References: <108101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108101/commits/5df323e12c53c30130d081fe3652adefba4f9e8e
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

suggested by @abathur
---
 pkgs/stdenv/generic/setup.sh | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 890a709a1c98..01ae31fc9919 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -710,8 +710,9 @@ substituteStream() {
 }
 
 consumeEntire() {
-    # read returns non-0 on EOF, so we want read to fail
-    if IFS='' read -r -N 2147483647 $1; then
+    # read returns 0 when delimiter \x04 (EOF) is found
+    # if we don’t find it, we haven’t gotten all of the data yet
+    if ! IFS='' read -r -d $'\x04' $1; then
         echo "consumeEntire(): ERROR: Input null bytes, won't process" >&2
         return 1
     fi
