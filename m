From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] rocm-related: 5.4.X -> 5.7.0
Date: Thu, 05 Oct 2023 00:20:30 +0000
Message-ID: <258328.rc1346621097@nixpkgs.nixlore.dev>
In-Reply-To: <258328.rc1346562118@nixpkgs.nixlore.dev>
References: <258328@nixpkgs.nixlore.dev> <258328.rc1346562118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258328#discussion_r1346621097
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/5/llvm/stage-3/mlir.nix b/pkgs/development/rocm-modules/5/llvm/stage-3/mlir.nix
> @@ -0,0 +1,69 @@
> [...]
> +  extraPostInstall = ''
> +    mkdir -p $out/bin
> +    mv bin/mlir-tblgen $out/bin
> +  '';
> +
> +  checkTargets = [ "check-${targetName}" ];
> +  requiredSystemFeatures = [ "big-parallel" ];
> +  isBroken = true; # `DebugTranslation.cpp:139:10: error: no matching function for call to 'get'`

I was able to build this with:

```diff
diff --git a/pkgs/development/rocm-modules/5/llvm/stage-3/fix-debug-translation.patch b/pkgs/development/rocm-modules/5/llvm/stage-3/fix-debug-translation.patch
new file mode 100644
index 000000000000..f319969bf866
--- /dev/null
+++ b/pkgs/development/rocm-modules/5/llvm/stage-3/fix-debug-translation.patch
@@ -0,0 +1,24 @@
+diff --git a/lib/Target/LLVMIR/DebugTranslation.cpp b/lib/Target/LLVMIR/DebugTranslation.cppb
+index f409aa413cf..441558beed5 100644
+--- a/lib/Target/LLVMIR/DebugTranslation.cpp
++++ b/lib/Target/LLVMIR/DebugTranslation.cpp
+@@ -141,7 +141,8 @@ llvm::DIDerivedType *DebugTranslation::translateImpl(DIDerivedTypeAttr attr) {
+       /*File=*/nullptr, /*Line=*/0,
+       /*Scope=*/nullptr, translate(attr.getBaseType()), attr.getSizeInBits(),
+       attr.getAlignInBits(), attr.getOffsetInBits(),
+-      /*DWARFAddressSpace=*/std::nullopt, /*Flags=*/llvm::DINode::FlagZero);
++      /*DWARFAddressSpace=*/std::nullopt, llvm::dwarf::DW_MSPACE_LLVM_none,
++      /*Flags=*/llvm::DINode::FlagZero);
+ }
+ 
+ llvm::DIFile *DebugTranslation::translateImpl(DIFileAttr attr) {
+@@ -172,7 +173,8 @@ DebugTranslation::translateImpl(DILocalVariableAttr attr) {
+       llvmCtx, translate(attr.getScope()), getMDStringOrNull(attr.getName()),
+       translate(attr.getFile()), attr.getLine(), translate(attr.getType()),
+       attr.getArg(),
+-      /*Flags=*/llvm::DINode::FlagZero, attr.getAlignInBits(),
++      /*Flags=*/llvm::DINode::FlagZero, llvm::dwarf::DW_MSPACE_LLVM_none,
++      attr.getAlignInBits(),
+       /*Annotations=*/nullptr);
+ }
+ 
diff --git a/pkgs/development/rocm-modules/5/llvm/stage-3/mlir.nix b/pkgs/development/rocm-modules/5/llvm/stage-3/mlir.nix
index 0e0dcabec60c..1a5924a553c8 100644
--- a/pkgs/development/rocm-modules/5/llvm/stage-3/mlir.nix
+++ b/pkgs/development/rocm-modules/5/llvm/stage-3/mlir.nix
@@ -15,6 +15,11 @@ callPackage ../base.nix rec {
   buildMan = false; # No man pages to build
   targetName = "mlir";
   targetDir = targetName;
+
+  extraPatches = [
+    ./fix-debug-translation.patch
+  ];
+
   extraNativeBuildInputs = [ clr ];
 
   extraBuildInputs = [
@@ -42,19 +47,9 @@ callPackage ../base.nix rec {
     substituteInPlace CMakeLists.txt \
       --replace "EXISTS \''${UNITTEST_DIR}/googletest/include/gtest/gtest.h" "FALSE"
 
-    substituteInPlace test/CMakeLists.txt \
-      --replace "FileCheck count not" "" \
-      --replace "list(APPEND MLIR_TEST_DEPENDS mlir_rocm_runtime)" ""
-
-    substituteInPlace lib/ExecutionEngine/CMakeLists.txt \
-      --replace "return()" ""
-
     # Remove problematic tests
-    rm test/CAPI/execution_engine.c
-    rm test/Target/LLVMIR/llvmir-intrinsics.mlir
-    rm test/Target/LLVMIR/llvmir.mlir
     rm test/Target/LLVMIR/openmp-llvm.mlir
-    rm test/mlir-cpu-runner/*.mlir
+    rm test/mlir-spirv-cpu-runner/*.mlir
     rm test/mlir-vulkan-runner/*.mlir
   '';
 
@@ -65,5 +60,4 @@ callPackage ../base.nix rec {
 
   checkTargets = [ "check-${targetName}" ];
   requiredSystemFeatures = [ "big-parallel" ];
-  isBroken = true; # `DebugTranslation.cpp:139:10: error: no matching function for call to 'get'`
 }
-- 
```

but still very confused why the release version is broken 😅
