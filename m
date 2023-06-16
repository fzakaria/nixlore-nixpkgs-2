From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] gcc: convert `-n "$enableMultilib"` conditional from bash to Nix
Date: Fri, 16 Jun 2023 09:34:21 +0000
Message-ID: <238069.patch.90763852f154@nixpkgs.nixlore.dev>
In-Reply-To: <238069@nixpkgs.nixlore.dev>
References: <238069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238069/commits/90763852f154f1529b0d46959f7dd4e07991fb0b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/compilers/gcc/common/builder.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/compilers/gcc/common/builder.nix b/pkgs/development/compilers/gcc/common/builder.nix
index f262bc12e868..613a0acd4f86 100644
--- a/pkgs/development/compilers/gcc/common/builder.nix
+++ b/pkgs/development/compilers/gcc/common/builder.nix
@@ -222,15 +222,15 @@ in {
         substituteInPlace "$i" --replace "$out" "${builtins.placeholder "lib"}"
     done
 
-    if [ -n "$enableMultilib" ]; then
-        moveToOutput "${targetConfigSlash}lib64/lib*.so*" "${builtins.placeholder "lib"}"
-        moveToOutput "${targetConfigSlash}lib64/lib*.la"  "${builtins.placeholder "lib"}"
-        moveToOutput "${targetConfigSlash}lib64/lib*.dylib" "${builtins.placeholder "lib"}"
+  '' + lib.optionalString (finalAttrs.enableMultilib) ''
+    moveToOutput "${targetConfigSlash}lib64/lib*.so*" "${builtins.placeholder "lib"}"
+    moveToOutput "${targetConfigSlash}lib64/lib*.la"  "${builtins.placeholder "lib"}"
+    moveToOutput "${targetConfigSlash}lib64/lib*.dylib" "${builtins.placeholder "lib"}"
 
-        for i in "${builtins.placeholder "lib"}/${ifNullThen targetConfig ""}"/lib64/*.{la,py}; do
-            substituteInPlace "$i" --replace "$out" "${builtins.placeholder "lib"}"
-        done
-    fi
+    for i in "${builtins.placeholder "lib"}/${ifNullThen targetConfig ""}"/lib64/*.{la,py}; do
+        substituteInPlace "$i" --replace "$out" "${builtins.placeholder "lib"}"
+    done
+  '' + ''
 
     # Remove `fixincl' to prevent a retained dependency on the
     # previous gcc.
