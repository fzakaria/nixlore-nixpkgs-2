From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/33] lib/systems: rename vendors.none -> vendors.""
Date: Wed, 31 May 2023 16:53:51 +0000
Message-ID: <235230.patch.89007a7ce4f9@nixpkgs.nixlore.dev>
In-Reply-To: <235230@nixpkgs.nixlore.dev>
References: <235230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235230/commits/89007a7ce4f9f35c7f0a0ab4f49d86357350f332
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gnu-config does not recognize `none` as a vendor -- that string
describes a *kernel*
---
 lib/systems/parse.nix                   | 12 ++--
 pkgs/build-support/rust/lib/default.nix | 85 +++++++++++++++++++++++++
 2 files changed, 91 insertions(+), 6 deletions(-)

diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 6fd72885ab97..617727e4bace 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -236,7 +236,10 @@ rec {
     # bottom of https://sourceforge.net/p/mingw-w64/wiki2/Unicode%20apps/
     w64 = {};
 
-    none = {};
+    # gnu-config distinguishes between `foo-bar-baz` and
+    # `foo-unknown-bar-baz`; we use `""` to represent the
+    # former case.
+    "" = { name = ""; };
     unknown = {};
   };
 
@@ -422,7 +425,7 @@ rec {
       else if elemAt l 1 == "windows"
         then { cpu = elemAt l 0;                      kernel = "windows";  abi = "msvc";     }
       else if (elemAt l 1) == "elf"
-        then { cpu = elemAt l 0; vendor = "unknown";  kernel = "none";     abi = elemAt l 1; }
+        then { cpu = elemAt l 0;                      kernel = "none";     abi = elemAt l 1; }
       else   { cpu = elemAt l 0;                      kernel = elemAt l 1;                   };
     "3" =
       # cpu-kernel-environment
@@ -432,7 +435,6 @@ rec {
         cpu    = elemAt l 0;
         kernel = elemAt l 1;
         abi    = elemAt l 2;
-        vendor = "unknown";
       }
       # cpu-vendor-os
       else if elemAt l 1 == "apple" ||
@@ -517,9 +519,7 @@ rec {
 
   tripleFromSkeleton = { cpu, vendor, kernel, optExecFormat?"", abi }: let
     optAbi = lib.optionalString (abi != "unknown") "-${abi}";
-
-    # this allows to print a "vendorless" skeleton
-    optVendor = lib.optionalString (vendor != null) "-${vendor}";
+    optVendor = lib.optionalString (vendor != "") "-${vendor}";
   in
     # gnu-config considers "mingw32" and "cygwin" to be kernels.
     # This is obviously bogus, which is why nixpkgs has historically
diff --git a/pkgs/build-support/rust/lib/default.nix b/pkgs/build-support/rust/lib/default.nix
index dad8ab528235..48e218b31365 100644
--- a/pkgs/build-support/rust/lib/default.nix
+++ b/pkgs/build-support/rust/lib/default.nix
@@ -5,6 +5,91 @@
 }:
 
 rec {
+  # https://doc.rust-lang.org/reference/conditional-compilation.html#target_arch
+  toTargetArch = platform:
+    /**/ if platform ? rustc.platform then platform.rustc.platform.arch
+    else if platform.isAarch32 then "arm"
+    else if platform.isMips64  then "mips64"     # never add "el" suffix
+    else if platform.isPower64 then "powerpc64"  # never add "le" suffix
+    else platform.parsed.cpu.name;
+
+  # https://doc.rust-lang.org/reference/conditional-compilation.html#target_os
+  toTargetOs = platform:
+    /**/ if platform ? rustc.platform then platform.rustc.platform.os or "none"
+    else if platform.isDarwin then "macos"
+    else platform.parsed.kernel.name;
+
+  # https://doc.rust-lang.org/reference/conditional-compilation.html#target_family
+  toTargetFamily = platform:
+    if platform ? rustc.platform.target-family
+    then
+      (
+        # Since https://github.com/rust-lang/rust/pull/84072
+        # `target-family` is a list instead of single value.
+        let
+          f = platform.rustc.platform.target-family;
+        in
+        if builtins.isList f then f else [ f ]
+      )
+    else lib.optional platform.isUnix "unix"
+      ++ lib.optional platform.isWindows "windows";
+
+  # https://doc.rust-lang.org/reference/conditional-compilation.html#target_vendor
+  toTargetVendor = platform: if platform.isDarwin then "apple" else let
+    inherit (platform.parsed) vendor;
+  in
+    platform.rustc.platform.vendor or {
+    "w64" = "pc";
+    "" = "unknown";
+  }.${vendor.name} or vendor.name;
+
+  # Returns the name of the rust target, even if it is custom. Adjustments are
+  # because rust has slightly different naming conventions than we do.
+  toRustTarget = platform: let
+    inherit (platform.parsed) cpu kernel abi;
+    cpu_ = platform.rustc.platform.arch or {
+      "armv7a" = "armv7";
+      "armv7l" = "armv7";
+      "armv6l" = "arm";
+      "armv5tel" = "armv5te";
+      "riscv64" = "riscv64gc";
+    }.${cpu.name} or cpu.name;
+    vendor_ = toTargetVendor platform;
+  in platform.rustc.config
+    or "${cpu_}-${vendor_}-${kernel.name}${lib.optionalString (abi.name != "unknown") "-${abi.name}"}";
+
+  # Returns the name of the rust target if it is standard, or the json file
+  # containing the custom target spec.
+  toRustTargetSpec = platform:
+    if platform ? rustc.platform
+    then builtins.toFile (toRustTarget platform + ".json") (builtins.toJSON platform.rustc.platform)
+    else toRustTarget platform;
+
+  # Returns the name of the rust target if it is standard, or the
+  # basename of the file containing the custom target spec, without
+  # the .json extension.
+  #
+  # This is the name used by Cargo for target subdirectories.
+  toRustTargetSpecShort = platform:
+    lib.removeSuffix ".json"
+      (baseNameOf "${toRustTargetSpec platform}");
+
+  # When used as part of an environment variable name, triples are
+  # uppercased and have all hyphens replaced by underscores:
+  #
+  # https://github.com/rust-lang/cargo/pull/9169
+  # https://github.com/rust-lang/cargo/issues/8285#issuecomment-634202431
+  #
+  toRustTargetForUseInEnvVars = platform:
+    lib.strings.replaceStrings ["-"] ["_"]
+      (lib.strings.toUpper
+        (toRustTargetSpecShort platform));
+
+  # Returns true if the target is no_std
+  # https://github.com/rust-lang/rust/blob/2e44c17c12cec45b6a682b1e53a04ac5b5fcc9d2/src/bootstrap/config.rs#L415-L421
+  IsNoStdTarget = platform: let rustTarget = toRustTarget platform; in
+    builtins.any (t: lib.hasInfix t rustTarget) ["-none" "nvptx" "switch" "-uefi"];
+
   # These environment variables must be set when using `cargo-c` and
   # several other tools which do not deal well with cross
   # compilation.  The symptom of the problem they fix is errors due
