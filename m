From: "Greg Pfeil" <greg@technomadic.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] setup-hooks: Correct unset var check in patch-shebangs.sh
Date: Thu, 22 Dec 2022 05:37:52 +0000
Message-ID: <207203.patch.d8fac4433f5e@nixpkgs.nixlore.dev>
In-Reply-To: <207203@nixpkgs.nixlore.dev>
References: <207203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207203/commits/d8fac4433f5e1d70ef3e1a962d4e95c38123af8a
X-GitHub-Login: sellout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pathName` was being checked with `-z` (zero-length string) instead of `-v` (set
variable). This errors when `patchShebangs` is called in a script with `set -o
nounset` enabled.
---
 pkgs/build-support/setup-hooks/patch-shebangs.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
index 04ebcd2cc64e..052ae96433e3 100644
--- a/pkgs/build-support/setup-hooks/patch-shebangs.sh
+++ b/pkgs/build-support/setup-hooks/patch-shebangs.sh
@@ -53,7 +53,7 @@ patchShebangs() {
         read -r oldInterpreterLine < "$f"
         read -r oldPath arg0 args <<< "${oldInterpreterLine:2}"
 
-        if [[ -z "$pathName" ]]; then
+        if [[ ! -v pathName ]]; then
             if [[ -n $strictDeps && $f == "$NIX_STORE"* ]]; then
                 pathName=HOST_PATH
             else
