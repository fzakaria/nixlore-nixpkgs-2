From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] gcc: convert `test -n "$crossMingw" -a -n "$crossStageStatic"` from bash to Nix
Date: Fri, 16 Jun 2023 09:34:20 +0000
Message-ID: <238069.patch.e9fcfe9ff59f@nixpkgs.nixlore.dev>
In-Reply-To: <238069@nixpkgs.nixlore.dev>
References: <238069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238069/commits/e9fcfe9ff59fef41b3fafb04b494816c71c58b2b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/common/builder.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/gcc/common/builder.nix b/pkgs/development/compilers/gcc/common/builder.nix
index 57d5d4e7671e..f262bc12e868 100644
--- a/pkgs/development/compilers/gcc/common/builder.nix
+++ b/pkgs/development/compilers/gcc/common/builder.nix
@@ -166,13 +166,13 @@ in {
         rm -Rf zlib
     fi
 
-    if test -n "$crossMingw" -a -n "$withoutTargetLibc"; then
-        mkdir -p ../mingw
-        # --with-build-sysroot expects that:
-        cp -R $libcCross/include ../mingw
-        configureFlags="$configureFlags --with-build-sysroot=`pwd`/.."
-    fi
+  '' + lib.optionalString (finalAttrs.crossMingw && finalAttrs.withoutTargetLibc) ''
+    mkdir -p ../mingw
+    # --with-build-sysroot expects that:
+    cp -R $libcCross/include ../mingw
+    configureFlags="$configureFlags --with-build-sysroot=`pwd`/.."
 
+  '' + ''
     # Perform the build in a different directory.
     mkdir ../build
     cd ../build
