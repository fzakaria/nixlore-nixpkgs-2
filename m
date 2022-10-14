From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_10: Make `mkExtraBuildCommands` overridable
Date: Fri, 14 Oct 2022 16:24:56 +0000
Message-ID: <196006.patch.929211986a69@nixpkgs.nixlore.dev>
In-Reply-To: <196006@nixpkgs.nixlore.dev>
References: <196006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196006/commits/929211986a69718c03fef6dc6edc3490c2e12021
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/compilers/llvm/10/default.nix | 35 ++++++++++---------
 1 file changed, 18 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/compilers/llvm/10/default.nix b/pkgs/development/compilers/llvm/10/default.nix
index 5cb6c278659d..e77adfe96d66 100644
--- a/pkgs/development/compilers/llvm/10/default.nix
+++ b/pkgs/development/compilers/llvm/10/default.nix
@@ -36,16 +36,6 @@ let
 
   tools = lib.makeExtensible (tools: let
     callPackage = newScope (tools // { inherit stdenv cmake libxml2 python3 isl release_version version fetch buildLlvmTools; });
-    mkExtraBuildCommands0 = cc: ''
-      rsrc="$out/resource-root"
-      mkdir "$rsrc"
-      ln -s "${cc.lib}/lib/clang/${release_version}/include" "$rsrc"
-      echo "-resource-dir=$rsrc" >> $out/nix-support/cc-cflags
-    '';
-    mkExtraBuildCommands = cc: mkExtraBuildCommands0 cc + ''
-      ln -s "${targetLlvmLibraries.compiler-rt.out}/lib" "$rsrc/lib"
-      ln -s "${targetLlvmLibraries.compiler-rt.out}/share" "$rsrc/share"
-    '';
 
   bintoolsNoLibc' =
     if bootBintoolsNoLibc == null
@@ -58,6 +48,17 @@ let
 
   in {
 
+    mkExtraBuildCommands0 = cc: ''
+      rsrc="$out/resource-root"
+      mkdir "$rsrc"
+      ln -s "${cc.lib}/lib/clang/${release_version}/include" "$rsrc"
+      echo "-resource-dir=$rsrc" >> $out/nix-support/cc-cflags
+    '';
+    mkExtraBuildCommands = cc: tools.mkExtraBuildCommands0 cc + ''
+      ln -s "${targetLlvmLibraries.compiler-rt.out}/lib" "$rsrc/lib"
+      ln -s "${targetLlvmLibraries.compiler-rt.out}/share" "$rsrc/share"
+    '';
+
     libllvm = callPackage ./llvm {
       inherit llvm_meta;
     };
@@ -102,7 +103,7 @@ let
       extraPackages = [
         targetLlvmLibraries.compiler-rt
       ];
-      extraBuildCommands = mkExtraBuildCommands cc;
+      extraBuildCommands = tools.mkExtraBuildCommands cc;
     };
 
     libcxxClang = wrapCCWith rec {
@@ -112,7 +113,7 @@ let
         targetLlvmLibraries.libcxxabi
         targetLlvmLibraries.compiler-rt
       ];
-      extraBuildCommands = mkExtraBuildCommands cc;
+      extraBuildCommands = tools.mkExtraBuildCommands cc;
     };
 
     lld = callPackage ./lld {
@@ -160,7 +161,7 @@ let
         echo "-lunwind" >> $out/nix-support/cc-ldflags
       '' + lib.optionalString stdenv.targetPlatform.isWasm ''
         echo "-fno-exceptions" >> $out/nix-support/cc-cflags
-      '' + mkExtraBuildCommands cc;
+      '' + tools.mkExtraBuildCommands cc;
     };
 
     clangNoLibcxx = wrapCCWith rec {
@@ -174,7 +175,7 @@ let
         echo "-rtlib=compiler-rt" >> $out/nix-support/cc-cflags
         echo "-B${targetLlvmLibraries.compiler-rt}/lib" >> $out/nix-support/cc-cflags
         echo "-nostdlib++" >> $out/nix-support/cc-cflags
-      '' + mkExtraBuildCommands cc;
+      '' + tools.mkExtraBuildCommands cc;
     };
 
     clangNoLibc = wrapCCWith rec {
@@ -187,7 +188,7 @@ let
       extraBuildCommands = ''
         echo "-rtlib=compiler-rt" >> $out/nix-support/cc-cflags
         echo "-B${targetLlvmLibraries.compiler-rt}/lib" >> $out/nix-support/cc-cflags
-      '' + mkExtraBuildCommands cc;
+      '' + tools.mkExtraBuildCommands cc;
     };
 
     clangNoCompilerRt = wrapCCWith rec {
@@ -197,7 +198,7 @@ let
       extraPackages = [ ];
       extraBuildCommands = ''
         echo "-nostartfiles" >> $out/nix-support/cc-cflags
-      '' + mkExtraBuildCommands0 cc;
+      '' + tools.mkExtraBuildCommands0 cc;
     };
 
     clangNoCompilerRtWithLibc = wrapCCWith rec {
@@ -205,7 +206,7 @@ let
       libcxx = null;
       bintools = bintools';
       extraPackages = [ ];
-      extraBuildCommands = mkExtraBuildCommands0 cc;
+      extraBuildCommands = tools.mkExtraBuildCommands0 cc;
     };
 
   });
