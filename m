From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] cc-wrapper: decodeWhitespaceFileURL NIX_LDFLAGS
Date: Tue, 06 Sep 2022 19:39:37 +0000
Message-ID: <190044.patch.d68a8d22d105@nixpkgs.nixlore.dev>
In-Reply-To: <190044@nixpkgs.nixlore.dev>
References: <190044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190044/commits/d68a8d22d1059df3b5863ea37bde1f805dd3d0a8
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/cc-wrapper.sh | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
index 83b6817798f2..88b2d77ed3ef 100644
--- a/pkgs/build-support/cc-wrapper/cc-wrapper.sh
+++ b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
@@ -139,12 +139,14 @@ if [ "$dontLink" != 1 ]; then
 
     # Add the flags that should only be passed to the compiler when
     # linking.
-    extraAfter+=($(filterRpathFlags "$linkType" $NIX_CFLAGS_LINK_@suffixSalt@))
+    for i in $(filterRpathFlags "$linkType" $NIX_CFLAGS_LINK_@suffixSalt@); do
+        extraAfter+=("$(decodeWhitespaceFileURL $i)")
+    done
 
     # Add the flags that should be passed to the linker (and prevent
     # `ld-wrapper' from adding NIX_LDFLAGS_@suffixSalt@ again).
     for i in $(filterRpathFlags "$linkType" $NIX_LDFLAGS_BEFORE_@suffixSalt@); do
-        extraBefore+=("-Wl,$i")
+        extraBefore+=("-Wl,$(decodeWhitespaceFileURL $i)")
     done
     if [[ "$linkType" == dynamic && -n "$NIX_DYNAMIC_LINKER_@suffixSalt@" ]]; then
         extraBefore+=("-Wl,-dynamic-linker=$NIX_DYNAMIC_LINKER_@suffixSalt@")
@@ -152,8 +154,10 @@ if [ "$dontLink" != 1 ]; then
     for i in $(filterRpathFlags "$linkType" $NIX_LDFLAGS_@suffixSalt@); do
         if [ "${i:0:3}" = -L/ ]; then
             extraAfter+=("$i")
+        elif [ "${i:0:7}" = -Lfile: ]; then
+            extraAfter+=("-L$(decodeWhitespaceFileURL ${i:2})")
         else
-            extraAfter+=("-Wl,$i")
+            extraAfter+=("-Wl,$(decodeWhitespaceFileURL $i)")
         fi
     done
     export NIX_LINK_TYPE_@suffixSalt@=$linkType
