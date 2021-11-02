From: "milahu" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] autoPatchhelfHook: call addToDepCache recursive
Date: Tue, 02 Nov 2021 18:10:09 +0000
Message-ID: <144270.patch.6bd563361d2b@nixpkgs.nixlore.dev>
In-Reply-To: <144270@nixpkgs.nixlore.dev>
References: <144270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144270/commits/6bd563361d2b7fe433a8b68bc32cd6abede393af
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/auto-patchelf.sh | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.sh b/pkgs/build-support/setup-hooks/auto-patchelf.sh
index 4b3a1c5c3909..f4f7880ff815 100644
--- a/pkgs/build-support/setup-hooks/auto-patchelf.sh
+++ b/pkgs/build-support/setup-hooks/auto-patchelf.sh
@@ -89,6 +89,7 @@ populateCacheForDep() {
 
             local soname="${found%.so*}"
             local foundso=
+            # TODO make this recursive?
             for foundso in "$rpathElem/$soname".so*; do
                 addToDepCache "$foundso"
             done
@@ -175,7 +176,7 @@ findDependency() {
 
     if [ $depCacheInitialised -eq 0 ]; then
         for lib in "${autoPatchelfLibs[@]}"; do
-            for so in "$lib/"*.so*; do addToDepCache "$so"; done
+            find "$lib" -not -type -d '(' -name '*.so' -or -name '*.so.*' ')' | while read so; do addToDepCache "$so"; done
         done
         depCacheInitialised=1
     fi
