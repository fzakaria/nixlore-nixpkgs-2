From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] setup.sh: fix faulty array inclusion condition
Date: Sun, 11 Jul 2021 01:15:17 +0000
Message-ID: <129903.patch.7d5c5cfd9cee@nixpkgs.nixlore.dev>
In-Reply-To: <129903@nixpkgs.nixlore.dev>
References: <129903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129903/commits/7d5c5cfd9cee05116aace0a41cc5ace0489364e6
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/setup.sh | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 3515439337c6..1729d026e0f4 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -363,20 +363,22 @@ findInputs() {
     # Sanity check
     (( "$hostOffset" <= "$targetOffset" )) || exit 1
 
+    # shellcheck disable=SC2034
+    local emptyArray=()
     local varVar="${pkgAccumVarVars[$(( hostOffset + 1 ))]}"
     local varRef="${varVar}[$(( targetOffset - hostOffset ))]"
-    local var="${!varRef}"
+    # var is a reference to an array and can sometimes be undefined
+    local -n var="${!varRef:-emptyArray}"
     unset -v varVar varRef
 
-    # var is a reference to an array and can sometimes be undefined
-    # so checking the array with "${!var}[@]" does not work
-    # check if $pkgs is in the var ref array
     # TODO(@Ericson2314): Restore using associative array
-    if [[ "${var}[*]" = *" $pkg "* ]]; then
-        return 0
-    fi
+    for el in "${var[@]}"; do
+        if [[ "$el" = "$pkg" ]]; then
+            return 0
+        fi
+    done
 
-    eval "$var"'+=("$pkg")'
+    var+=("$pkg")
 
     if ! [ -e "$pkg" ]; then
         echo "build input $pkg does not exist" >&2
