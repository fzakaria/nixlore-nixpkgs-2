From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libgcc: 11.3.0 -> 12.2.0
Date: Sat, 06 May 2023 06:37:09 +0000
Message-ID: <230269.patch.720dc7c27d97@nixpkgs.nixlore.dev>
In-Reply-To: <230269@nixpkgs.nixlore.dev>
References: <230269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230269/commits/720dc7c27d9731618f100ee84af75cfc43fc2225
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable gcov to fix the build.
---
 pkgs/development/libraries/gcc/libgcc/default.nix | 6 ++++--
 pkgs/top-level/all-packages.nix                   | 1 -
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/gcc/libgcc/default.nix b/pkgs/development/libraries/gcc/libgcc/default.nix
index 094bb7e7a1d3..835956055448 100644
--- a/pkgs/development/libraries/gcc/libgcc/default.nix
+++ b/pkgs/development/libraries/gcc/libgcc/default.nix
@@ -78,8 +78,7 @@ stdenvNoLibs.mkDerivation rec {
         tm.h \
         options.h \
         insn-constants.h \
-        insn-modes.h \
-        gcov-iov.h
+        insn-modes.h
     )
     mkdir -p "$buildRoot/gcc/include"
   ''
@@ -141,6 +140,9 @@ stdenvNoLibs.mkDerivation rec {
     # Do not have dynamic linker without libc
     "--enable-static"
     "--disable-shared"
+
+    # Avoid dependency on gcc.
+    "--disable-gcov"
   ];
 
   makeFlags = [ "MULTIBUILDTOP:=../" ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 82ecbc9e124c..bde6c0eafabe 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17999,7 +17999,6 @@ with pkgs;
 
   libgcc = callPackage ../development/libraries/gcc/libgcc {
     stdenvNoLibs = gccStdenvNoLibs; # cannot be built with clang it seems
-    gcc = gcc11; # fails to build with gcc12
   };
 
   # This is for e.g. LLVM libraries on linux.
