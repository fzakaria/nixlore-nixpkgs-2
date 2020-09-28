From: "Kevin Quick" <kquick@galois.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] Update gnat-wrapper determination of extra flags, ensuring defaults.
Date: Mon, 28 Sep 2020 19:51:36 +0000
Message-ID: <99027.patch.893651acb98d@nixpkgs.nixlore.dev>
In-Reply-To: <99027@nixpkgs.nixlore.dev>
References: <99027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99027/commits/893651acb98df2dc937c47e6a4fa32e3a4029749
X-GitHub-Login: kquick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/gnat-wrapper.sh | 38 ++++++++++++-------
 1 file changed, 24 insertions(+), 14 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/gnat-wrapper.sh b/pkgs/build-support/cc-wrapper/gnat-wrapper.sh
index 30a074612d97..e1be6831e3c3 100644
--- a/pkgs/build-support/cc-wrapper/gnat-wrapper.sh
+++ b/pkgs/build-support/cc-wrapper/gnat-wrapper.sh
@@ -91,20 +91,30 @@ if [ "${NIX_ENFORCE_NO_NATIVE_@suffixSalt@:-0}" = 1 ]; then
     params=(${rest+"${rest[@]}"})
 fi
 
-if [ "$(basename $0)x" = "gnatmakex" ]; then
-    extraBefore=("--GNATBIND=@out@/bin/gnatbind" "--GNATLINK=@out@/bin/gnatlink")
-    extraAfter=($NIX_GNATFLAGS_COMPILE_@suffixSalt@)
-fi
-
-if [ "$(basename $0)x" = "gnatbindx" ]; then
-    extraBefore=()
-    extraAfter=($NIX_GNATFLAGS_COMPILE_@suffixSalt@)
-fi
-
-if [ "$(basename $0)x" = "gnatlinkx" ]; then
-    extraBefore=()
-    extraAfter=("--GCC=@out@/bin/gcc")
-fi
+toolname=$(basename "$0")
+case $toolname in
+    gnatmake)
+        extraBefore=("--GNATBIND=@out@/bin/gnatbind"
+                     "--GNATLINK=@out@/bin/gnatlink")
+        # Explicit multi-word to array conversion
+        # shellcheck disable=SC2206
+        extraAfter=($NIX_GNATFLAGS_COMPILE_@suffixSalt@)
+        ;;
+    gnatbind)
+        extraBefore=()
+        # Explicit multi-word to array conversion
+        # shellcheck disable=SC2206
+        extraAfter=($NIX_GNATFLAGS_COMPILE_@suffixSalt@)
+        ;;
+    gnatlink)
+        extraBefore=()
+        extraAfter=("--GCC=@out@/bin/gcc")
+        ;;
+    *)
+        extraBefore=()
+        extraAfter=()
+        ;;
+esac
 
 # As a very special hack, if the arguments are just `-v', then don't
 # add anything.  This is to prevent `gcc -v' (which normally prints
