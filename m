From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] cc-wrapper: readArrayString NIX_CFLAGS NIX_LDFLAGS
Date: Wed, 07 Sep 2022 13:00:42 +0000
Message-ID: <190126.patch.685135f09440@nixpkgs.nixlore.dev>
In-Reply-To: <190126@nixpkgs.nixlore.dev>
References: <190126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190126/commits/685135f09440adb00e3c3891068d0aab9c4e2a07
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/cc-wrapper.sh | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
index 83b6817798f2..afce186105fe 100644
--- a/pkgs/build-support/cc-wrapper/cc-wrapper.sh
+++ b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
@@ -139,17 +139,23 @@ if [ "$dontLink" != 1 ]; then
 
     # Add the flags that should only be passed to the compiler when
     # linking.
-    extraAfter+=($(filterRpathFlags "$linkType" $NIX_CFLAGS_LINK_@suffixSalt@))
+    readArrayString _flags "$NIX_CFLAGS_LINK_@suffixSalt@"
+    filterRpathFlagsArray _flags "$linkType"
+    extraAfter+=("${_flags[@]}")
 
     # Add the flags that should be passed to the linker (and prevent
     # `ld-wrapper' from adding NIX_LDFLAGS_@suffixSalt@ again).
-    for i in $(filterRpathFlags "$linkType" $NIX_LDFLAGS_BEFORE_@suffixSalt@); do
+    readArrayString _flags "$NIX_LDFLAGS_BEFORE_@suffixSalt@"
+    filterRpathFlagsArray _flags "$linkType"
+    for i in "${_flags[@]}"; do
         extraBefore+=("-Wl,$i")
     done
     if [[ "$linkType" == dynamic && -n "$NIX_DYNAMIC_LINKER_@suffixSalt@" ]]; then
         extraBefore+=("-Wl,-dynamic-linker=$NIX_DYNAMIC_LINKER_@suffixSalt@")
     fi
-    for i in $(filterRpathFlags "$linkType" $NIX_LDFLAGS_@suffixSalt@); do
+    readArrayString _flags "$NIX_LDFLAGS_@suffixSalt@"
+    filterRpathFlagsArray _flags "$linkType"
+    for i in "${_flags[@]}"; do
         if [ "${i:0:3}" = -L/ ]; then
             extraAfter+=("$i")
         else
