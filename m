From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_{7-12} stdenvs: link all resource files from compiler-rt
Date: Sat, 15 May 2021 15:12:07 +0000
Message-ID: <123121.patch.a805a4119f21@nixpkgs.nixlore.dev>
In-Reply-To: <123121@nixpkgs.nixlore.dev>
References: <123121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123121/commits/a805a4119f21e519732f4258b7e0080cc3ddfb76
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Likely due to an oversight, after 7869d1654517c028aa76fc1dedc9b5ac301a867a
some of the resource files of compiler-rt are installed to $dev/include
instead of $out/share which breaks the assumption of multiple cc
wrappers in llvmPackages. To resolve this without causing a mass rebuild
on darwin, link the files from the wrong location into the correct place
in clang's resource root.

The proper fix for this is #123103 which however causes a darwin stdenv
rebuild and should go through staging first.
---
 pkgs/development/compilers/llvm/10/default.nix | 4 +++-
 pkgs/development/compilers/llvm/11/default.nix | 4 +++-
 pkgs/development/compilers/llvm/12/default.nix | 4 +++-
 pkgs/development/compilers/llvm/7/default.nix  | 3 +++
 pkgs/development/compilers/llvm/8/default.nix  | 3 +++
 pkgs/development/compilers/llvm/9/default.nix  | 3 +++
 6 files changed, 18 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/10/default.nix b/pkgs/development/compilers/llvm/10/default.nix
index e2e78e16d797..e75290da711b 100644
--- a/pkgs/development/compilers/llvm/10/default.nix
+++ b/pkgs/development/compilers/llvm/10/default.nix
@@ -26,7 +26,9 @@ let
     '';
     mkExtraBuildCommands = cc: mkExtraBuildCommands0 cc + ''
       ln -s "${targetLlvmLibraries.compiler-rt.out}/lib" "$rsrc/lib"
-      ln -s "${targetLlvmLibraries.compiler-rt.out}/share" "$rsrc/share"
+      mkdir -p "$rsrc/share"
+      ln -s "${targetLlvmLibraries.compiler-rt.out}/share/"* "$rsrc/share/"
+      ln -s "${targetLlvmLibraries.compiler-rt.dev}/include/"*.txt "$rsrc/share/"
     '';
 
   in {
diff --git a/pkgs/development/compilers/llvm/11/default.nix b/pkgs/development/compilers/llvm/11/default.nix
index 69c6564babe7..bf409ca0dc76 100644
--- a/pkgs/development/compilers/llvm/11/default.nix
+++ b/pkgs/development/compilers/llvm/11/default.nix
@@ -28,7 +28,9 @@ let
     '';
     mkExtraBuildCommands = cc: mkExtraBuildCommands0 cc + ''
       ln -s "${targetLlvmLibraries.compiler-rt.out}/lib" "$rsrc/lib"
-      ln -s "${targetLlvmLibraries.compiler-rt.out}/share" "$rsrc/share"
+      mkdir -p "$rsrc/share"
+      ln -s "${targetLlvmLibraries.compiler-rt.out}/share/"* "$rsrc/share/"
+      ln -s "${targetLlvmLibraries.compiler-rt.dev}/include/"*.txt "$rsrc/share/"
     '';
 
   in {
diff --git a/pkgs/development/compilers/llvm/12/default.nix b/pkgs/development/compilers/llvm/12/default.nix
index ea054107e056..db5022763952 100644
--- a/pkgs/development/compilers/llvm/12/default.nix
+++ b/pkgs/development/compilers/llvm/12/default.nix
@@ -35,7 +35,9 @@ let
     '';
     mkExtraBuildCommands = cc: mkExtraBuildCommands0 cc + ''
       ln -s "${targetLlvmLibraries.compiler-rt.out}/lib" "$rsrc/lib"
-      ln -s "${targetLlvmLibraries.compiler-rt.out}/share" "$rsrc/share"
+      mkdir -p "$rsrc/share"
+      ln -s "${targetLlvmLibraries.compiler-rt.out}/share/"* "$rsrc/share/"
+      ln -s "${targetLlvmLibraries.compiler-rt.dev}/include/"*.txt "$rsrc/share/"
     '';
 
   in {
diff --git a/pkgs/development/compilers/llvm/7/default.nix b/pkgs/development/compilers/llvm/7/default.nix
index 7aa3f9099cc9..8f33e07fa483 100644
--- a/pkgs/development/compilers/llvm/7/default.nix
+++ b/pkgs/development/compilers/llvm/7/default.nix
@@ -26,6 +26,9 @@ let
     '';
     mkExtraBuildCommands = cc: mkExtraBuildCommands0 cc + ''
       ln -s "${targetLlvmLibraries.compiler-rt.out}/lib" "$rsrc/lib"
+      mkdir -p "$rsrc/share"
+      ln -s "${targetLlvmLibraries.compiler-rt.out}/share/"* "$rsrc/share/"
+      ln -s "${targetLlvmLibraries.compiler-rt.dev}/include/"*.txt "$rsrc/share/"
     '';
 
   in {
diff --git a/pkgs/development/compilers/llvm/8/default.nix b/pkgs/development/compilers/llvm/8/default.nix
index bcbbd155e36c..3eb2e219bef1 100644
--- a/pkgs/development/compilers/llvm/8/default.nix
+++ b/pkgs/development/compilers/llvm/8/default.nix
@@ -26,6 +26,9 @@ let
     '';
     mkExtraBuildCommands = cc: mkExtraBuildCommands0 cc + ''
       ln -s "${targetLlvmLibraries.compiler-rt.out}/lib" "$rsrc/lib"
+      mkdir -p "$rsrc/share"
+      ln -s "${targetLlvmLibraries.compiler-rt.out}/share/"* "$rsrc/share/"
+      ln -s "${targetLlvmLibraries.compiler-rt.dev}/include/"*.txt "$rsrc/share/"
     '';
 
   in {
diff --git a/pkgs/development/compilers/llvm/9/default.nix b/pkgs/development/compilers/llvm/9/default.nix
index 0660bac137f6..e6130f4952c9 100644
--- a/pkgs/development/compilers/llvm/9/default.nix
+++ b/pkgs/development/compilers/llvm/9/default.nix
@@ -26,6 +26,9 @@ let
     '';
     mkExtraBuildCommands = cc: mkExtraBuildCommands0 cc + ''
       ln -s "${targetLlvmLibraries.compiler-rt.out}/lib" "$rsrc/lib"
+      mkdir -p "$rsrc/share"
+      ln -s "${targetLlvmLibraries.compiler-rt.out}/share/"* "$rsrc/share/"
+      ln -s "${targetLlvmLibraries.compiler-rt.dev}/include/"*.txt "$rsrc/share/"
     '';
 
   in {
