From: "Rahul Butani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] stdenv: support UEFI targets
Date: Fri, 14 Apr 2023 12:33:14 +0000
Message-ID: <226145.patch.7eec7e1fdf2e@nixpkgs.nixlore.dev>
In-Reply-To: <226145@nixpkgs.nixlore.dev>
References: <226145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226145/commits/7eec7e1fdf2eff6a7ee2f90fe4e290414bc1c0e5
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for GCC: https://wiki.osdev.org/UEFI_App_Bare_Bones

`nix-build --expr "(import ./. { crossSystem = (import ./lib).systems.examples.i686-uefi; }).stdenv"`
`nix-build --expr "(import ./. { crossSystem = (import ./lib).systems.examples.i686-uefi; }).buildPackages.rustc"`
`nix-build --expr "(import ./. { crossSystem = (import ./lib).systems.examples.x86_64-uefi; }).lanzaboote"`

`rustc` wants a linker that supports MSVC link flags; the `cc-wrapper`
wrapped clang does not (though I think the `lld` underneath would be
fine)
---
 lib/systems/default.nix                       |  2 +-
 lib/systems/examples.nix                      | 31 +++++++++++++++++++
 lib/systems/inspect.nix                       |  4 +++
 lib/systems/parse.nix                         |  3 ++
 pkgs/build-support/cc-wrapper/default.nix     |  2 +-
 .../rust/build-rust-package/default.nix       |  2 +-
 .../compilers/llvm/15/compiler-rt/default.nix |  8 +++--
 .../development/compilers/llvm/15/default.nix |  9 ++++--
 .../compilers/llvm/15/libcxxabi/default.nix   |  2 +-
 .../compilers/llvm/15/llvm/default.nix        |  4 +--
 pkgs/development/compilers/rust/default.nix   |  4 ++-
 pkgs/tools/misc/lanzaboote/default.nix        | 28 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |  5 ++-
 13 files changed, 90 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/tools/misc/lanzaboote/default.nix

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 7e6fa5ecfb4b..f7d7e4801c1e 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -50,7 +50,7 @@ rec {
         else if final.isFreeBSD             then "fblibc"
         else if final.isNetBSD              then "nblibc"
         else if final.isAvr                 then "avrlibc"
-        else if final.isNone                then "newlib"
+        else if final.isUefi                then "none" # TODO: execute can actually be QEMU?
         # TODO(@Ericson2314) think more about other operating systems
         else                                     "native/impure";
       # Choose what linker we wish to use by default. Someday we might also
diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 9ea2e3b56e92..c1ef8fd23d0a 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -191,6 +191,8 @@ rec {
     };
   };
 
+
+
   aarch64-embedded = {
     config = "aarch64-none-elf";
     libc = "newlib";
@@ -221,6 +223,35 @@ rec {
     libc = "newlib";
   };
 
+  #
+  # UEFI
+  #
+
+  # See: https://github.com/rust-lang/rust/pull/56769/files#r241916113
+  i686-uefi = {
+    # config = "i686-unknown-windows-gnu";
+    config = "i686-pc-win32-coff";
+    rust.config = "i686-unknown-uefi";
+    useLLVM = true;
+    libc = null;
+  };
+
+  x86_64-uefi = {
+    # config = "x86_64-unknown-windows-msvc";
+    config = "x86_64-pc-win32-coff";
+    rust.config = "x86_64-unknown-uefi";
+    useLLVM = true;
+    libc = null;
+  };
+
+  aarch64-uefi = {
+    # config = "aarch64-unknown-windows-msvc";
+    config = "aarch64-pc-win32-coff";
+    rust.config = "aarch64-unknown-uefi";
+    useLLVM = true;
+    libc = null;
+  };
+
   #
   # Redox
   #
diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index b32c8630107b..6319dd49d091 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -6,6 +6,8 @@ with lib.lists;
 let abis_ = abis; in
 let abis = lib.mapAttrs (_: abi: builtins.removeAttrs abi [ "assertions" ]) abis_; in
 
+# TODO: isUefi
+
 rec {
   # these patterns are to be matched against {host,build,target}Platform.parsed
   patterns = rec {
@@ -82,6 +84,8 @@ rec {
     isMusl         = with abis; map (a: { abi = a; }) [ musl musleabi musleabihf muslabin32 muslabi64 ];
     isUClibc       = with abis; map (a: { abi = a; }) [ uclibc uclibceabi uclibceabihf ];
 
+    isUefi         = { /* kernel = kernels.windows; replace with none? */ abi = abis.coff; vendor = vendors.pc; }; # this may not be restrictive enough? TODO
+
     isEfi = [
       { cpu = { family = "arm"; version = "6"; }; }
       { cpu = { family = "arm"; version = "7"; }; }
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index bd3366e140bf..75dce98e3398 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -377,6 +377,9 @@ rec {
     uclibceabihf = { float = "hard"; };
     uclibc       = {};
 
+    # object format, not an abi...
+    coff         = {}; # TODO: probably assert win32?
+
     unknown = {};
   };
 
diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 1f1d7489a988..ab7d3b7bbd8c 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -474,7 +474,7 @@ stdenv.mkDerivation {
     ## Hardening support
     ##
     + ''
-      export hardening_unsupported_flags="${builtins.concatStringsSep " " (cc.hardeningUnsupportedFlags or [])}"
+      export hardening_unsupported_flags="${builtins.concatStringsSep " " ((cc.hardeningUnsupportedFlags or []) ++ lib.optional targetPlatform.isUefi "pic") /* TODO: where should this go? */}"
     ''
 
     # Machine flags. These are necessary to support
diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index a1bddeb6c49d..a10dcde49b99 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -134,7 +134,7 @@ stdenv.mkDerivation ((removeAttrs args [ "depsExtraArgs" "cargoUpdateHook" "carg
 
   buildInputs = buildInputs
     ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ]
-    ++ lib.optionals stdenv.hostPlatform.isMinGW [ windows.pthreads ];
+    ++ lib.optionals (stdenv.hostPlatform.isMinGW && stdenv.hostPlatform.libc != null) [ windows.pthreads ]; # TODO: gate for UEFI correctly
 
   patches = cargoPatches ++ patches;
 
diff --git a/pkgs/development/compilers/llvm/15/compiler-rt/default.nix b/pkgs/development/compilers/llvm/15/compiler-rt/default.nix
index a3f2355c6a0b..cbf884be7957 100644
--- a/pkgs/development/compilers/llvm/15/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/15/compiler-rt/default.nix
@@ -7,7 +7,7 @@
 let
 
   useLLVM = stdenv.hostPlatform.useLLVM or false;
-  bareMetal = stdenv.hostPlatform.parsed.kernel.name == "none";
+  bareMetal = (stdenv.hostPlatform.parsed.kernel.name == "none") || stdenv.hostPlatform.isUefi; # TODO: shouldn't need to special case UEFI here... can we actually drop win32 from our triple?
   haveLibc = stdenv.cc.libc != null;
   inherit (stdenv.hostPlatform) isMusl isGnu;
 
@@ -31,9 +31,11 @@ stdenv.mkDerivation {
     ++ lib.optional stdenv.isDarwin xcbuild.xcrun;
   buildInputs = lib.optional stdenv.hostPlatform.isDarwin libcxxabi;
 
-  env.NIX_CFLAGS_COMPILE = toString [
+  env.NIX_CFLAGS_COMPILE = toString ([
     "-DSCUDO_DEFAULT_OPTIONS=DeleteSizeMismatch=0:DeallocationTypeMismatch=0"
-  ];
+  ] ++ lib.optional stdenv.hostPlatform.isUefi [
+    "-U_MSC_VER"
+  ]);
 
   cmakeFlags = [
     "-DCOMPILER_RT_DEFAULT_TARGET_ONLY=ON"
diff --git a/pkgs/development/compilers/llvm/15/default.nix b/pkgs/development/compilers/llvm/15/default.nix
index d4fd2d9bec6d..7ecc2dcffc07 100644
--- a/pkgs/development/compilers/llvm/15/default.nix
+++ b/pkgs/development/compilers/llvm/15/default.nix
@@ -208,14 +208,17 @@ in let
       bintools = tools.bintools-unwrapped;
     };
 
-    clangUseLLVM = wrapCCWith rec {
+    clangUseLLVM =
+    if stdenv.targetPlatform.libc == null then
+      builtins.trace "yo" tools.clangNoLibc # TODO: gate correctly...
+    else wrapCCWith rec {
       cc = tools.clang-unwrapped;
       libcxx = targetLlvmLibraries.libcxx;
       bintools = bintools';
       extraPackages = [
         libcxx.cxxabi
         targetLlvmLibraries.compiler-rt
-      ] ++ lib.optionals (!stdenv.targetPlatform.isWasm) [
+      ] ++ lib.optionals (!stdenv.targetPlatform.isWasm && stdenv.targetPlatform.libc != null) [ # TODO: gate on uefi correctly
         targetLlvmLibraries.libunwind
       ];
       extraBuildCommands = mkExtraBuildCommands cc;
@@ -224,7 +227,7 @@ in let
           "-Wno-unused-command-line-argument"
           "-B${targetLlvmLibraries.compiler-rt}/lib"
         ]
-        ++ lib.optional (!stdenv.targetPlatform.isWasm) "--unwindlib=libunwind"
+        ++ lib.optional (!stdenv.targetPlatform.isWasm && stdenv.targetPlatform.libc != null) "--unwindlib=libunwind" # TODO: gate on UEFI correctly
         ++ lib.optional
           (!stdenv.targetPlatform.isWasm && stdenv.targetPlatform.useLLVM or false)
           "-lunwind"
diff --git a/pkgs/development/compilers/llvm/15/libcxxabi/default.nix b/pkgs/development/compilers/llvm/15/libcxxabi/default.nix
index cb5fa44f0700..ad7c7a2c5ce9 100644
--- a/pkgs/development/compilers/llvm/15/libcxxabi/default.nix
+++ b/pkgs/development/compilers/llvm/15/libcxxabi/default.nix
@@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
   '';
 
   nativeBuildInputs = [ cmake ninja python3 ];
-  buildInputs = lib.optional (!stdenv.isDarwin && !stdenv.hostPlatform.isWasm) libunwind;
+  buildInputs = lib.optional (!stdenv.isDarwin && !stdenv.hostPlatform.isWasm && stdenv.hostPlatform.libc != null) libunwind;
 
   cmakeFlags = [
     "-DLLVM_ENABLE_RUNTIMES=libcxxabi"
diff --git a/pkgs/development/compilers/llvm/15/llvm/default.nix b/pkgs/development/compilers/llvm/15/llvm/default.nix
index de98c4361531..532142990eed 100644
--- a/pkgs/development/compilers/llvm/15/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/15/llvm/default.nix
@@ -9,7 +9,7 @@
 , python3
 , python3Packages
 , libffi
-, enableGoldPlugin ? libbfd.hasPluginAPI
+, enableGoldPlugin ? pkgsBuildBuild.libbfd.hasPluginAPI
 , libbfd
 , libpfm
 , libxml2
@@ -329,7 +329,7 @@ in stdenv.mkDerivation (rec {
     "-DSPHINX_OUTPUT_HTML=OFF"
     "-DSPHINX_WARNINGS_AS_ERRORS=OFF"
   ] ++ optionals (enableGoldPlugin) [
-    "-DLLVM_BINUTILS_INCDIR=${libbfd.dev}/include"
+    "-DLLVM_BINUTILS_INCDIR=${pkgsBuildBuild.libbfd.dev}/include"
   ] ++ optionals isDarwin [
     "-DLLVM_ENABLE_LIBCXX=ON"
     "-DCAN_TARGET_i386=false"
diff --git a/pkgs/development/compilers/rust/default.nix b/pkgs/development/compilers/rust/default.nix
index 42ca74c7164d..0f6e36dea649 100644
--- a/pkgs/development/compilers/rust/default.nix
+++ b/pkgs/development/compilers/rust/default.nix
@@ -82,7 +82,9 @@ in
         inherit CoreFoundation Security;
       };
       cargo-auditable = self.callPackage ./cargo-auditable.nix { };
-      cargo-auditable-cargo-wrapper = self.callPackage ./cargo-auditable-cargo-wrapper.nix { };
+      cargo-auditable-cargo-wrapper = self.callPackage ./cargo-auditable-cargo-wrapper.nix {
+        writeShellScriptBin = pkgsBuildBuild.writeShellScriptBin; # TODO: fix
+      };
       clippy = self.callPackage ./clippy.nix { inherit Security; };
     });
   };
diff --git a/pkgs/tools/misc/lanzaboote/default.nix b/pkgs/tools/misc/lanzaboote/default.nix
new file mode 100644
index 000000000000..edf36b6a4829
--- /dev/null
+++ b/pkgs/tools/misc/lanzaboote/default.nix
@@ -0,0 +1,28 @@
+{ rustPlatform, stdenv, fetchFromGitHub, lib }: rustPlatform.buildRustPackage rec {
+  pname = "lanzaboote-stub";
+  version = "0.2.0";
+  src = fetchFromGitHub {
+    owner = "nix-community";
+    repo = "lanzaboote";
+    rev = "v${version}";
+    hash = "sha256-PHnTsEOF5AzGJyc5E80L2aik3MsZ9G6EjZZg2dkh3vI=";
+  };
+  sourceRoot = "source/rust/stub";
+
+  cargoHash = "sha256-84KwSNnnW167KiyCgHDk7bDEUlYuS+TGtFKh3sMQOKo=";
+
+
+  # Needs unstable (TODO: remove this hack):
+  RUSTC_BOOTSTRAP = 1;
+  # TODO: limit supported platforms to UEFI
+  meta.platforms = lib.platforms.all;
+
+
+  # `cc-wrapper`/our clang doesn't understand MSVC link opts (hack):
+  RUSTFLAGS = "-C linker=${stdenv.cc.targetPrefix}ld.lld -C linker-flavor=ld.lld";
+
+  # Note: broken on i686-uefi: `flush_instruction_cache` is called but not
+  # defined
+  #
+  # TODO(@raitobezarius)
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 34235dea7ae3..6f1fba774bd1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5181,6 +5181,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
+  lanzaboote = callPackage ../tools/misc/lanzaboote { };
+
   lapce = callPackage ../applications/editors/lapce {
     inherit (darwin) libobjc;
     inherit (darwin.apple_sdk.frameworks) Security CoreServices ApplicationServices Carbon AppKit;
@@ -15469,7 +15471,7 @@ with pkgs;
       else if platform.isAndroid then 12
       else if platform.isLinux then 11
       else if platform.isWasm then 12
-      else latest_version;
+      else 15;
     # We take the "max of the mins". Why? Since those are lower bounds of the
     # supported version set, this is like intersecting those sets and then
     # taking the min bound of that.
@@ -20307,6 +20309,7 @@ with pkgs;
     else if name == "wasilibc" then targetPackages.wasilibc or wasilibc
     else if name == "relibc" then targetPackages.relibc or relibc
     else if stdenv.targetPlatform.isGhcjs then null
+    else if name == null then null # TODO: have a `isUefi` check like ghcJs above
     else throw "Unknown libc ${name}";
 
   libcCross = assert stdenv.targetPlatform != stdenv.buildPlatform; libcCrossChooser stdenv.targetPlatform.libc;
