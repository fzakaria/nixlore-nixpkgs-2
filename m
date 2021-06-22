From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/38] setup.sh: fatal: This word should yield a string, but it contains an array
Date: Tue, 22 Jun 2021 01:33:08 +0000
Message-ID: <127736.patch.acffdf410353@nixpkgs.nixlore.dev>
In-Reply-To: <127736@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736/commits/acffdf410353148e7ba4270c09fc50222adfdbd2
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

remove implicit array comparison in case
---
 pkgs/stdenv/generic/setup.sh | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index e1f0bf866e2a..e817b8651d39 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -358,16 +358,13 @@ findInputs() {
     local var="${!varRef}"
     unset -v varVar varRef
 
-    # TODO(@Ericson2314): Restore using associative array once Darwin
-    # nix-shell doesn't use impure bash. This should replace the O(n)
-    # case with an O(1) hash map lookup, assuming bash is implemented
-    # well :D.
-    local varSlice="${var}[*]"
-    # ${..-} to hack around old bash empty array problem
-    case "${!varSlice-}" in
-        *" $pkg "*) return 0 ;;
-    esac
-    unset -v varSlice
+    # var is a reference to an array and can sometimes be undefined
+    # so checking the array with "${!var}[@]" does not work
+    # check if $pkgs is in the var ref array
+    # TODO(@Ericson2314): Restore using associative array
+    if [[ "${var}[*]" = *" $pkg "* ]]; then
+        return 0
+    fi
 
     eval "$var"'+=("$pkg")'
 
