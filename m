From: "Victor Engmark" <vengmark@linz.govt.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] lib/tests: Clarify assignment
Date: Thu, 25 Nov 2021 20:41:29 +0000
Message-ID: <147412.patch.41fd1d8626ff@nixpkgs.nixlore.dev>
In-Reply-To: <147412@nixpkgs.nixlore.dev>
References: <147412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147412/commits/41fd1d8626ff890a28c43062e39c5318e72af35e
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The extra equal sign was confusing, and doesn't seem to be relevant.
---
 lib/tests/modules.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 1c6a907b7938..92740f92a16a 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -44,7 +44,7 @@ checkConfigError() {
     local errorContains=$1
     local err=""
     shift;
-    if err==$(evalConfig "$@" 2>&1 >/dev/null); then
+    if err="$(evalConfig "$@" 2>&1 >/dev/null)"; then
         echo 2>&1 "error: Expected error code, got exit code 0, while evaluating"
         reportFailure "$@"
         return 1
