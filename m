From: "Josh Channings" <josh.channings@musictribe.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libcxxabi: Skip dylib fixups for version symlinks
Date: Mon, 28 Nov 2022 09:24:43 +0000
Message-ID: <203425.patch.e37851a355a3@nixpkgs.nixlore.dev>
In-Reply-To: <203425@nixpkgs.nixlore.dev>
References: <203425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203425/commits/e37851a355a38f4cbfa33088c9861e8fbae4f4ef
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apart from being a no-op, this seems to cause the install to make a
copy, rather than keeping the symlinks intact.

(cherry picked from commit 252ea6511df5327518b65043d6813684813c067a)
---
 pkgs/development/compilers/llvm/10/libcxxabi/default.nix  | 2 ++
 pkgs/development/compilers/llvm/11/libcxxabi/default.nix  | 2 ++
 pkgs/development/compilers/llvm/12/libcxxabi/default.nix  | 2 ++
 pkgs/development/compilers/llvm/13/libcxxabi/default.nix  | 2 ++
 pkgs/development/compilers/llvm/14/libcxxabi/default.nix  | 2 ++
 pkgs/development/compilers/llvm/5/libcxxabi/default.nix   | 2 ++
 pkgs/development/compilers/llvm/6/libcxxabi/default.nix   | 2 ++
 pkgs/development/compilers/llvm/7/libcxxabi/default.nix   | 2 ++
 pkgs/development/compilers/llvm/8/libcxxabi/default.nix   | 2 ++
 pkgs/development/compilers/llvm/9/libcxxabi/default.nix   | 2 ++
 pkgs/development/compilers/llvm/git/libcxxabi/default.nix | 2 ++
 11 files changed, 22 insertions(+)

diff --git a/pkgs/development/compilers/llvm/10/libcxxabi/default.nix b/pkgs/development/compilers/llvm/10/libcxxabi/default.nix
index b046e627d831..0af20699a1dd 100644
--- a/pkgs/development/compilers/llvm/10/libcxxabi/default.nix
+++ b/pkgs/development/compilers/llvm/10/libcxxabi/default.nix
@@ -42,6 +42,8 @@ stdenv.mkDerivation {
 
   preInstall = lib.optionalString stdenv.isDarwin ''
     for file in lib/*.dylib; do
+      if [ -L "$file" ]; then continue; fi
+
       # Fix up the install name. Preserve the basename, just replace the path.
       installName="$out/lib/$(basename $(otool -D $file | tail -n 1))"
 
diff --git a/pkgs/development/compilers/llvm/11/libcxxabi/default.nix b/pkgs/development/compilers/llvm/11/libcxxabi/default.nix
index 6b5cf85d1ec3..ee410440d500 100644
--- a/pkgs/development/compilers/llvm/11/libcxxabi/default.nix
+++ b/pkgs/development/compilers/llvm/11/libcxxabi/default.nix
@@ -46,6 +46,8 @@ stdenv.mkDerivation {
 
   preInstall = lib.optionalString stdenv.isDarwin ''
     for file in lib/*.dylib; do
+      if [ -L "$file" ]; then continue; fi
+
       # Fix up the install name. Preserve the basename, just replace the path.
       installName="$out/lib/$(basename $(otool -D $file | tail -n 1))"
 
diff --git a/pkgs/development/compilers/llvm/12/libcxxabi/default.nix b/pkgs/development/compilers/llvm/12/libcxxabi/default.nix
index 3d9a92d9305d..8d3558a71fe4 100644
--- a/pkgs/development/compilers/llvm/12/libcxxabi/default.nix
+++ b/pkgs/development/compilers/llvm/12/libcxxabi/default.nix
@@ -44,6 +44,8 @@ stdenv.mkDerivation {
 
   preInstall = lib.optionalString stdenv.isDarwin ''
     for file in lib/*.dylib; do
+      if [ -L "$file" ]; then continue; fi
+
       # Fix up the install name. Preserve the basename, just replace the path.
       installName="$out/lib/$(basename $(otool -D $file | tail -n 1))"
 
diff --git a/pkgs/development/compilers/llvm/13/libcxxabi/default.nix b/pkgs/development/compilers/llvm/13/libcxxabi/default.nix
index 9043c6bff25b..a744bb514800 100644
--- a/pkgs/development/compilers/llvm/13/libcxxabi/default.nix
+++ b/pkgs/development/compilers/llvm/13/libcxxabi/default.nix
@@ -41,6 +41,8 @@ stdenv.mkDerivation rec {
 
   preInstall = lib.optionalString stdenv.isDarwin ''
     for file in lib/*.dylib; do
+      if [ -L "$file" ]; then continue; fi
+
       # Fix up the install name. Preserve the basename, just replace the path.
       installName="$out/lib/$(basename $(otool -D $file | tail -n 1))"
 
diff --git a/pkgs/development/compilers/llvm/14/libcxxabi/default.nix b/pkgs/development/compilers/llvm/14/libcxxabi/default.nix
index 26f4c4dba8e4..731038e86710 100644
--- a/pkgs/development/compilers/llvm/14/libcxxabi/default.nix
+++ b/pkgs/development/compilers/llvm/14/libcxxabi/default.nix
@@ -52,6 +52,8 @@ stdenv.mkDerivation rec {
   installPhase = if stdenv.isDarwin
     then ''
       for file in lib/*.dylib; do
+        if [ -L "$file" ]; then continue; fi
+
         # Fix up the install name. Preserve the basename, just replace the path.
         installName="$out/lib/$(basename $(otool -D $file | tail -n 1))"
 
diff --git a/pkgs/development/compilers/llvm/5/libcxxabi/default.nix b/pkgs/development/compilers/llvm/5/libcxxabi/default.nix
index 925c8947ccf5..ef47fb62e7bc 100644
--- a/pkgs/development/compilers/llvm/5/libcxxabi/default.nix
+++ b/pkgs/development/compilers/llvm/5/libcxxabi/default.nix
@@ -27,6 +27,8 @@ stdenv.mkDerivation {
 
   preInstall = lib.optionalString stdenv.isDarwin ''
     for file in lib/*.dylib; do
+      if [ -L "$file" ]; then continue; fi
+
       # Fix up the install name. Preserve the basename, just replace the path.
       installName="$out/lib/$(basename $(otool -D $file | tail -n 1))"
 
diff --git a/pkgs/development/compilers/llvm/6/libcxxabi/default.nix b/pkgs/development/compilers/llvm/6/libcxxabi/default.nix
index 3371a8ba1a15..38e47f8c25fe 100644
--- a/pkgs/development/compilers/llvm/6/libcxxabi/default.nix
+++ b/pkgs/development/compilers/llvm/6/libcxxabi/default.nix
@@ -27,6 +27,8 @@ stdenv.mkDerivation {
 
   preInstall = lib.optionalString stdenv.isDarwin ''
     for file in lib/*.dylib; do
+      if [ -L "$file" ]; then continue; fi
+
       # Fix up the install name. Preserve the basename, just replace the path.
       installName="$out/lib/$(basename $(otool -D $file | tail -n 1))"
 
diff --git a/pkgs/development/compilers/llvm/7/libcxxabi/default.nix b/pkgs/development/compilers/llvm/7/libcxxabi/default.nix
index 8be9690f5f40..693ceda0e32c 100644
--- a/pkgs/development/compilers/llvm/7/libcxxabi/default.nix
+++ b/pkgs/development/compilers/llvm/7/libcxxabi/default.nix
@@ -46,6 +46,8 @@ stdenv.mkDerivation {
 
   preInstall = lib.optionalString stdenv.isDarwin ''
     for file in lib/*.dylib; do
+      if [ -L "$file" ]; then continue; fi
+
       # Fix up the install name. Preserve the basename, just replace the path.
       installName="$out/lib/$(basename $(otool -D $file | tail -n 1))"
 
diff --git a/pkgs/development/compilers/llvm/8/libcxxabi/default.nix b/pkgs/development/compilers/llvm/8/libcxxabi/default.nix
index 6b4de0786b98..040b32d0d04f 100644
--- a/pkgs/development/compilers/llvm/8/libcxxabi/default.nix
+++ b/pkgs/development/compilers/llvm/8/libcxxabi/default.nix
@@ -42,6 +42,8 @@ stdenv.mkDerivation {
 
   preInstall = lib.optionalString stdenv.isDarwin ''
     for file in lib/*.dylib; do
+      if [ -L "$file" ]; then continue; fi
+
       # Fix up the install name. Preserve the basename, just replace the path.
       installName="$out/lib/$(basename $(otool -D $file | tail -n 1))"
 
diff --git a/pkgs/development/compilers/llvm/9/libcxxabi/default.nix b/pkgs/development/compilers/llvm/9/libcxxabi/default.nix
index b7c0c2b0475a..adb2f859da7e 100644
--- a/pkgs/development/compilers/llvm/9/libcxxabi/default.nix
+++ b/pkgs/development/compilers/llvm/9/libcxxabi/default.nix
@@ -42,6 +42,8 @@ stdenv.mkDerivation {
 
   preInstall = lib.optionalString stdenv.isDarwin ''
     for file in lib/*.dylib; do
+      if [ -L "$file" ]; then continue; fi
+
       # Fix up the install name. Preserve the basename, just replace the path.
       installName="$out/lib/$(basename $(otool -D $file | tail -n 1))"
 
diff --git a/pkgs/development/compilers/llvm/git/libcxxabi/default.nix b/pkgs/development/compilers/llvm/git/libcxxabi/default.nix
index 42a811e131b8..24335c697cd1 100644
--- a/pkgs/development/compilers/llvm/git/libcxxabi/default.nix
+++ b/pkgs/development/compilers/llvm/git/libcxxabi/default.nix
@@ -70,6 +70,8 @@ stdenv.mkDerivation rec {
 
   preInstall = lib.optionalString stdenv.isDarwin ''
     for file in lib/*.dylib; do
+      if [ -L "$file" ]; then continue; fi
+
       # Fix up the install name. Preserve the basename, just replace the path.
       installName="$out/lib/$(basename $(otool -D $file | tail -n 1))"
 
