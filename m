From: "Zaripov Kamil" <zaripov-kamil@yandex-team.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Move user-defined -idirafter to the end of args
Date: Mon, 19 Sep 2022 11:38:32 +0000
Message-ID: <191903.patch.35ca3b80eda4@nixpkgs.nixlore.dev>
In-Reply-To: <191903@nixpkgs.nixlore.dev>
References: <191903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191903/commits/35ca3b80eda422789cb59fa8b64d323e89d53a6b
X-GitHub-Login: tanshihaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/cc-wrapper.sh | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
index 83b6817798f2..11017077f1cc 100644
--- a/pkgs/build-support/cc-wrapper/cc-wrapper.sh
+++ b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
@@ -135,6 +135,27 @@ source @out@/nix-support/add-hardening.sh
 extraAfter=($NIX_CFLAGS_COMPILE_@suffixSalt@)
 extraBefore=(${hardeningCFlags[@]+"${hardeningCFlags[@]}"} $NIX_CFLAGS_COMPILE_BEFORE_@suffixSalt@)
 
+# Move all user-defined -idirafter from params to the extraAfter, so -idirafter with libs include
+# paths will be defined before user-defined -idirafter
+kept=()
+n=0
+N=${#params[@]}
+while (( $n < $N )); do
+    if [[ ${params[n]} =~ ^\-idirafter$ ]]; then
+        extraAfter+=("${params[n]}")
+        if (( $n+1 < $N )); then
+            extraAfter+=("${params[n+1]}")
+        fi
+        n+=1
+    elif [[ ${params[n]} =~ ^\-idirafter.+$ ]]; then
+        extraAfter+=("${params[n]}")
+    else
+        kept+=("${params[n]}")
+    fi
+    n+=1
+done
+params=(${kept+"${kept[@]}"})
+
 if [ "$dontLink" != 1 ]; then
 
     # Add the flags that should only be passed to the compiler when
