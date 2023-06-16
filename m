From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] gcc: convert bash `-z "$enableShared"` to Nix `!finalAttrs.enableShared`
Date: Fri, 16 Jun 2023 09:34:19 +0000
Message-ID: <238069.patch.1bdb79382e92@nixpkgs.nixlore.dev>
In-Reply-To: <238069@nixpkgs.nixlore.dev>
References: <238069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238069/commits/1bdb79382e92c0a5a67dba70af186af7e5aac5be
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/common/builder.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/gcc/common/builder.nix b/pkgs/development/compilers/gcc/common/builder.nix
index 59ce51061fe4..57d5d4e7671e 100644
--- a/pkgs/development/compilers/gcc/common/builder.nix
+++ b/pkgs/development/compilers/gcc/common/builder.nix
@@ -214,9 +214,9 @@ in {
     moveToOutput "${targetConfigSlash}lib/lib*.dll.a" "${builtins.placeholder "lib"}"
     moveToOutput "share/gcc-*/python" "${builtins.placeholder "lib"}"
 
-    if [ -z "$enableShared" ]; then
-        moveToOutput "${targetConfigSlash}lib/lib*.a" "${builtins.placeholder "lib"}"
-    fi
+  '' + lib.optionalString (!finalAttrs.enableShared) ''
+    moveToOutput "${targetConfigSlash}lib/lib*.a" "${builtins.placeholder "lib"}"
+  '' + ''
 
     for i in "${builtins.placeholder "lib"}/${ifNullThen targetConfig ""}"/lib/*.{la,py}; do
         substituteInPlace "$i" --replace "$out" "${builtins.placeholder "lib"}"
