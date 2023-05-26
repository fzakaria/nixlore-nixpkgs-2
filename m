From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_6_3: build with rust support
Date: Fri, 26 May 2023 22:16:15 +0000
Message-ID: <234311.patch.439b801c272f@nixpkgs.nixlore.dev>
In-Reply-To: <234311@nixpkgs.nixlore.dev>
References: <234311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234311/commits/439b801c272f26665994edc3e74b9f0e43b8fa8e
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/kernel/common-config.nix            |  3 ++
 pkgs/os-specific/linux/kernel/generic.nix     | 13 +++++-
 .../linux/kernel/manual-config.nix            |  7 ++-
 pkgs/os-specific/linux/kernel/patches.nix     | 46 +++++++++++++++++++
 .../linux/kernel/rust-bindgen-0.63-fix.patch  | 15 ++++++
 .../linux/kernel/rust-bindgen-0.65-fix.patch  | 14 ++++++
 .../linux/kernel/rust-bindgen-version.patch   | 14 ++++++
 pkgs/top-level/linux-kernels.nix              | 11 +++++
 8 files changed, 120 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/os-specific/linux/kernel/rust-bindgen-0.63-fix.patch
 create mode 100644 pkgs/os-specific/linux/kernel/rust-bindgen-0.65-fix.patch
 create mode 100644 pkgs/os-specific/linux/kernel/rust-bindgen-version.patch

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 370e88096320..5bb2dd33651f 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -1070,6 +1070,9 @@ let
     } // optionalAttrs (versionAtLeast version "5.4" && stdenv.hostPlatform.system == "x86_64-linux") {
       CHROMEOS_LAPTOP = module;
       CHROMEOS_PSTORE = module;
+    } // optionalAttrs (versionAtLeast version "6.3" && stdenv.hostPlatform.system == "x86_64-linux") {
+      RUST = yes;
+      GCC_PLUGINS = no;
     };
   };
 in
diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index 660521349053..1b40030f91dd 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -9,6 +9,9 @@
 , pahole
 , lib
 , stdenv
+, rustc
+, rustPlatform
+, rust-bindgen
 
 , # The kernel source tarball.
   src
@@ -113,6 +116,8 @@ let
         map ({extraConfig ? "", ...}: extraConfig) kernelPatches;
     in lib.concatStringsSep "\n" ([baseConfigStr] ++ configFromPatches);
 
+  withRust = ((configfile.moduleStructuredConfig.settings.RUST or {}).tristate or null) == "y";
+
   configfile = stdenv.mkDerivation {
     inherit ignoreConfigErrors autoModules preferBuiltin kernelArch extraMakeFlags;
     pname = "linux-config";
@@ -126,7 +131,11 @@ let
     depsBuildBuild = [ buildPackages.stdenv.cc ];
     nativeBuildInputs = [ perl gmp libmpc mpfr ]
       ++ lib.optionals (lib.versionAtLeast version "4.16") [ bison flex ]
-      ++ lib.optional (lib.versionAtLeast version "5.2") pahole;
+      ++ lib.optional (lib.versionAtLeast version "5.2") pahole
+      ++ lib.optionals withRust [ rust-bindgen rustc ]
+    ;
+
+    RUST_LIB_SRC = lib.optionalString withRust rustPlatform.rustLibSrc;
 
     # e.g. "defconfig"
     kernelBaseConfig = if defconfig != null then defconfig else stdenv.hostPlatform.linux-kernel.baseConfig or "defconfig";
@@ -195,7 +204,7 @@ let
     inherit kernelPatches randstructSeed extraMakeFlags extraMeta configfile;
     pos = builtins.unsafeGetAttrPos "version" args;
 
-    config = { CONFIG_MODULES = "y"; CONFIG_FW_LOADER = "m"; };
+    config = { CONFIG_MODULES = "y"; CONFIG_FW_LOADER = "m"; } // lib.optionalAttrs withRust { CONFIG_RUST = "y"; };
   } // lib.optionalAttrs (modDirVersion != null) { inherit modDirVersion; });
 
   passthru = basicArgs // {
diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index 1c244664975b..c3f71be42a4a 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -1,6 +1,7 @@
 { lib, stdenv, buildPackages, runCommand, nettools, bc, bison, flex, perl, rsync, gmp, libmpc, mpfr, openssl
 , libelf, cpio, elfutils, zstd, python3Minimal, zlib, pahole, ubootTools
 , fetchpatch
+, rustc, rust-bindgen, rustPlatform
 }:
 
 let
@@ -86,6 +87,7 @@ let
   } // config_;
 
   isModular = config.isYes "MODULES";
+  withRust = config.isYes "RUST";
 
   kernelConf = stdenv.hostPlatform.linux-kernel;
   target = kernelConf.target or "vmlinux";
@@ -107,7 +109,10 @@ stdenv.mkDerivation ({
   ] ++ optional  (lib.versionOlder version "5.8") libelf
     ++ optionals (lib.versionAtLeast version "4.16") [ bison flex ]
     ++ optionals (lib.versionAtLeast version "5.2")  [ cpio pahole zlib ]
-    ++ optional  (lib.versionAtLeast version "5.8")  elfutils;
+    ++ optional  (lib.versionAtLeast version "5.8")  elfutils
+    ++ optionals withRust [ rustc rust-bindgen ];
+
+  RUST_LIB_SRC = lib.optionalString withRust rustPlatform.rustLibSrc;
 
   patches =
     map (p: p.patch) kernelPatches
diff --git a/pkgs/os-specific/linux/kernel/patches.nix b/pkgs/os-specific/linux/kernel/patches.nix
index 972235c7f852..468566169445 100644
--- a/pkgs/os-specific/linux/kernel/patches.nix
+++ b/pkgs/os-specific/linux/kernel/patches.nix
@@ -66,4 +66,50 @@
       hash = "sha256-DYPWgraXPNeFkjtuDYkFXHnCJ4yDewrukM2CCAqC2BE=";
     };
   };
+
+  rust-bindgen-version = rec {
+    name = "rust-bindgen-version";
+    patch = ./rust-bindgen-version.patch;
+  };
+  rust-bindgen-0-63-fix = rec {
+    name = "rust-bindgen-0.63-fix";
+    patch = ./rust-bindgen-0.63-fix.patch;
+  };
+  rust-bindgen-0-65-fix = rec {
+    name = "rust-bindgen-0.65-fix";
+    patch = ./rust-bindgen-0.65-fix.patch;
+  };
+  # easiest way to make the rust-1-68-fix patch apply
+  rust-import-alloc-vec-modules = rec {
+    name = "rust-import-alloc-vec-modules";
+    patch = fetchpatch {
+      name = "rust-import-alloc-vec-modules.patch";
+      url = "https://github.com/Rust-for-Linux/linux/compare/3c01a424a37fe625052c68c8620f6aa701f77769...318c3cc8e107c2b36108132057ca90d0d56d1bd9.diff";
+      hash = "sha256-WNsfWDFZnloDYNH456bAupIq+7stc9hQIZPAhGIGGn4=";
+    };
+  };
+  rust-1-68-fix = rec {
+    name = "rust-1.68-fix";
+    patch = fetchpatch {
+      name = "rust-1.68.patch";
+      url = "https://github.com/Rust-for-Linux/linux/commit/3ed03f4da06ede71ac53cf25b9441a372e9f2487.diff";
+      hash = "sha256-szbc7YA93VDLFJrgG7V0BDs8q6WxCQhU30Sy33i5FGA=";
+      excludes = [
+        "scripts/Makefile.build"
+        "rust/kernel/init.rs"
+        "rust/kernel/lib.rs"
+        "rust/uapi/lib.rs"
+      ];
+    };
+  };
+  rust-1-70-fix = rec {
+    name = "rust-1.70-fix";
+    patch = fetchpatch {
+      name = "rust-1.70.patch";
+      url = "https://github.com/AsahiLinux/linux/commit/496a1b061691f01602aa63d2a8027cf3020d4bb8.diff";
+      hash = "sha256-bBhm4gMqVGRNuVecbJKnPfryGsDOJ71qpMo6a6VNDio=";
+      # this hunk only applies to downstream asahi changes
+      excludes = [ "scripts/Makefile.build" ];
+    };
+  };
 }
diff --git a/pkgs/os-specific/linux/kernel/rust-bindgen-0.63-fix.patch b/pkgs/os-specific/linux/kernel/rust-bindgen-0.63-fix.patch
new file mode 100644
index 000000000000..4b5e9a225d18
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/rust-bindgen-0.63-fix.patch
@@ -0,0 +1,15 @@
+diff --git a/rust/Makefile b/rust/Makefile
+index bfe16bcd9..2116b1b7e 100644
+--- a/rust/Makefile
++++ b/rust/Makefile
+@@ -333,8 +333,8 @@ $(obj)/bindings/bindings_generated.rs: $(src)/bindings/bindings_helper.h \
+ # given it is `libclang`; but for consistency, future Clang changes and/or
+ # a potential future GCC backend for `bindgen`, we disable it too.
+ $(obj)/bindings/bindings_helpers_generated.rs: private bindgen_target_flags = \
+-    --blacklist-type '.*' --whitelist-var '' \
+-    --whitelist-function 'rust_helper_.*'
++    --blocklist-type '.*' --allowlist-var '' \
++    --allowlist-function 'rust_helper_.*'
+ $(obj)/bindings/bindings_helpers_generated.rs: private bindgen_target_cflags = \
+     -I$(objtree)/$(obj) -Wno-missing-prototypes -Wno-missing-declarations
+ $(obj)/bindings/bindings_helpers_generated.rs: private bindgen_target_extra = ; \
diff --git a/pkgs/os-specific/linux/kernel/rust-bindgen-0.65-fix.patch b/pkgs/os-specific/linux/kernel/rust-bindgen-0.65-fix.patch
new file mode 100644
index 000000000000..75f10cc12156
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/rust-bindgen-0.65-fix.patch
@@ -0,0 +1,14 @@
+diff --git a/rust/Makefile b/rust/Makefile
+index aee0701..bc4bfbb 100644
+--- a/rust/Makefile
++++ b/rust/Makefile
+@@ -288,7 +288,7 @@ quiet_cmd_bindgen = BINDGEN $@
+ 	$(BINDGEN) $< $(bindgen_target_flags) \
+ 		--use-core --with-derive-default --ctypes-prefix core::ffi --no-layout-tests \
+ 		--no-debug '.*' \
+-		--size_t-is-usize -o $@ -- $(bindgen_c_flags_final) -DMODULE \
++		-o $@ -- $(bindgen_c_flags_final) -DMODULE \
+ 		$(bindgen_target_cflags) $(bindgen_target_extra)
+ 
+ $(obj)/bindings/bindings_generated.rs: private bindgen_target_flags = \
+
diff --git a/pkgs/os-specific/linux/kernel/rust-bindgen-version.patch b/pkgs/os-specific/linux/kernel/rust-bindgen-version.patch
new file mode 100644
index 000000000000..695cb2ceaeff
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/rust-bindgen-version.patch
@@ -0,0 +1,14 @@
+diff --git a/scripts/rust_is_available.sh b/scripts/rust_is_available.sh
+index aebbf1913..b7b0a4abc 100755
+--- a/scripts/rust_is_available.sh
++++ b/scripts/rust_is_available.sh
+@@ -102,8 +102,7 @@ fi
+ # Check that the `libclang` used by the Rust bindings generator is suitable.
+ bindgen_libclang_version=$( \
+ 	LC_ALL=C "$BINDGEN" $(dirname $0)/rust_is_available_bindgen_libclang.h 2>&1 >/dev/null \
+-		| grep -F 'clang version ' \
+-		| grep -oE '[0-9]+\.[0-9]+\.[0-9]+' \
++		| grep -oP 'clang version \K[0-9]+\.[0-9]+\.[0-9]+' \
+ 		| head -n 1 \
+ )
+ bindgen_libclang_min_version=$($min_tool_version llvm)
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index fc6f2288349a..45a5bdd3436b 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -180,6 +180,12 @@ in {
       kernelPatches = [
         kernelPatches.bridge_stp_helper
         kernelPatches.request_key_helper
+        kernelPatches.rust-bindgen-version
+        kernelPatches.rust-bindgen-0-63-fix
+        kernelPatches.rust-bindgen-0-65-fix
+        kernelPatches.rust-import-alloc-vec-modules
+        kernelPatches.rust-1-68-fix
+        kernelPatches.rust-1-70-fix
       ];
     };
 
@@ -188,6 +194,11 @@ in {
         kernelPatches = [
           kernelPatches.bridge_stp_helper
           kernelPatches.request_key_helper
+          kernelPatches.rust-bindgen-version
+          kernelPatches.rust-bindgen-0-63-fix
+          kernelPatches.rust-bindgen-0-65-fix
+          kernelPatches.rust-1-68-fix
+          kernelPatches.rust-1-70-fix
         ];
       };
       latest = packageAliases.linux_latest.kernel;
