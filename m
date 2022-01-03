From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] llvmPackages*.libllvm: drop outputs.patch for llvm-config.patch
Date: Mon, 03 Jan 2022 13:43:29 +0000
Message-ID: <152944.c1004101524@nixpkgs.nixlore.dev>
In-Reply-To: <152944@nixpkgs.nixlore.dev>
References: <152944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152944#issuecomment-1004101524
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I think I've finally untangled it. As it turns out `llvm-config` uses `LLVM_ENABLE_DYLIB` and `LLVM_LINK_DYLIB` to determine whether a) `libLLVM.so` is available and b) whether it should be used by default (`--shared-mode` uses this for example).

Both these values are influenced by `LLVM_LINK_LLVM_DYLIB=ON` in our case, so we need to pass this via `CROSS_TOOLCHAIN_FLAGS_NATIVE` as well — except that does not work because building the full (!) `libLLVM.so` as part of `NATIVE` just fails (and is also undesireable). To work around this we need to patch `llvm-config` to link statically against the relevant LLVM components.

As you can see for LLVM 11, the `BuildVariables.inc` used by `llvm-config` is now practically equivalent (I'll leave the system libs part as an exercise for later…). What's left now is to check all the builds (again), i. e. I don't know yet if the patch applies everywhere.

```diff
--- build/NATIVE/tools/llvm-config/BuildVariables.inc	2022-01-03 13:06:13.482576812 +0100
+++ build/tools/llvm-config/BuildVariables.inc	2022-01-03 13:05:36.917470071 +0100
@@ -16,19 +16,19 @@
 //===----------------------------------------------------------------------===//
 
 #define LLVM_SRC_ROOT "/home/lukas/src/nix/nixpkgs/llvm-11.1.0.src"
-#define LLVM_OBJ_ROOT "/home/lukas/src/nix/nixpkgs/llvm-11.1.0.src/build/NATIVE"
+#define LLVM_OBJ_ROOT "/home/lukas/src/nix/nixpkgs/llvm-11.1.0.src/build"
 #define LLVM_CPPFLAGS "-D_GNU_SOURCE -D__STDC_CONSTANT_MACROS -D__STDC_FORMAT_MACROS -D__STDC_LIMIT_MACROS"
 #define LLVM_CFLAGS " -D_GNU_SOURCE -D__STDC_CONSTANT_MACROS -D__STDC_FORMAT_MACROS -D__STDC_LIMIT_MACROS"
 #define LLVM_LDFLAGS ""
 #define LLVM_CXXFLAGS "-std=c++14   -fno-exceptions -D_GNU_SOURCE -D__STDC_CONSTANT_MACROS -D__STDC_FORMAT_MACROS -D__STDC_LIMIT_MACROS"
 #define LLVM_BUILDMODE "Release"
 #define LLVM_LIBDIR_SUFFIX ""
-#define LLVM_INSTALL_BINDIR "/1rz4g4znpzjwh1xymhjpm42vipw92pr73vdgl6xs1hycac8kf2n9/bin"
-#define LLVM_INSTALL_LIBDIR "/0sra2y18lr3h6j58qjm0w46yv36h1wjmilb09n8aimdpivdymscx/lib"
-#define LLVM_INSTALL_INCLUDEDIR "/02qcpld1y6xhs5gz9bchpxaw0xdhmsp5dv88lh25r2ss44kh8dxz/include"
+#define LLVM_INSTALL_BINDIR "/nix/store/f8w4zhgy974b3hsvfif3b6fj4wfb5506-llvm-aarch64-unknown-linux-gnu-11.1.0/bin"
+#define LLVM_INSTALL_LIBDIR "/nix/store/609l10l12vdlgq5vc72sfi4iaiqnv5bh-llvm-aarch64-unknown-linux-gnu-11.1.0-lib/lib"
+#define LLVM_INSTALL_INCLUDEDIR "/nix/store/2ajndk42qqh609ml69lih3liwigvwc43-llvm-aarch64-unknown-linux-gnu-11.1.0-dev/include"
 #define LLVM_INSTALL_CMAKEDIR "/02qcpld1y6xhs5gz9bchpxaw0xdhmsp5dv88lh25r2ss44kh8dxz/lib/cmake/llvm/"
 #define LLVM_TARGETS_BUILT "AArch64 AMDGPU ARM AVR BPF Hexagon Lanai Mips MSP430 NVPTX PowerPC RISCV Sparc SystemZ WebAssembly X86 XCore"
-#define LLVM_SYSTEM_LIBS "-lrt -ldl -lpthread -lm -lxml2"
+#define LLVM_SYSTEM_LIBS "-lz -lrt -ldl -ltinfo -lpthread -lm -lxml2"
 #define LLVM_BUILD_SYSTEM "cmake"
 #define LLVM_HAS_RTTI 1
 #define LLVM_ENABLE_DYLIB 1
@@ -37,4 +37,4 @@
 #define LLVM_DYLIB_COMPONENTS "all"
 #define LLVM_DYLIB_VERSION "11"
 #define LLVM_HAS_GLOBAL_ISEL 1
-#define LLVM_TOOLS_INSTALL_DIR "/1rz4g4znpzjwh1xymhjpm42vipw92pr73vdgl6xs1hycac8kf2n9/bin"
+#define LLVM_TOOLS_INSTALL_DIR "/nix/store/f8w4zhgy974b3hsvfif3b6fj4wfb5506-llvm-aarch64-unknown-linux-gnu-11.1.0/bin"
```
