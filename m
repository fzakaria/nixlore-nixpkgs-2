From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: replace string expasion with array element check
Date: Mon, 19 Jul 2021 09:30:01 +0000
Message-ID: <130621.patch.761f94c851e1@nixpkgs.nixlore.dev>
In-Reply-To: <130621@nixpkgs.nixlore.dev>
References: <130621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130621/commits/761f94c851e168bc499afc1a69929cae2d126a16
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/setup.sh | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 066ef6ed9eb3..e74acad569af 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -353,23 +353,24 @@ findInputs() {
     # Sanity check
     (( "$hostOffset" <= "$targetOffset" )) || exit -1
 
+    # shellcheck disable=SC2034
+    local emptyArray=()
     local varVar="${pkgAccumVarVars[$hostOffset + 1]}"
     local varRef="$varVar[\$targetOffset - \$hostOffset]"
-    local var="${!varRef}"
+    local -n arrayRef="${!varRef:emptyArray}"
     unset -v varVar varRef
 
     # TODO(@Ericson2314): Restore using associative array once Darwin
     # nix-shell doesn't use impure bash. This should replace the O(n)
     # case with an O(1) hash map lookup, assuming bash is implemented
     # well :D.
-    local varSlice="$var[*]"
-    # ${..-} to hack around old bash empty array problem
-    case "${!varSlice-}" in
-        *" $pkg "*) return 0 ;;
-    esac
-    unset -v varSlice
+    for el in "${arrayRef[@]}"; do
+        if [[ "$el" = "$pkg" ]]; then
+            return 0
+        fi
+    done
 
-    eval "$var"'+=("$pkg")'
+    arrayRef+=("$pkg")
 
     if ! [ -e "$pkg" ]; then
         echo "build input $pkg does not exist" >&2
