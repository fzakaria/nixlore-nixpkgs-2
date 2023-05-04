From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] cctools-llvm: add at 15.0.7
Date: Thu, 04 May 2023 01:55:08 +0000
Message-ID: <229786.patch.c2fd6fe18f74@nixpkgs.nixlore.dev>
In-Reply-To: <229786@nixpkgs.nixlore.dev>
References: <229786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229786/commits/c2fd6fe18f74f86a8efd7d29c630a3641275bb6f
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cctools-llvm is a replacement for cctools that replaces as much of
cctools with equivalents from LLVM that it can reasonably do. This was
motivated by wanting to reduce dependencies on cctools, which are
updated infrequently by upstream.

To provide a motivating example, the version of `strip` included in
cctools cannot properly strip the archives in compiler-rt in LLVM 15.
Paths are left to bootstrap tools, resulting in failed requisites checks
in the final stdenv build. Since `strip` needs replaced, other tools
were replaced as well.

Note that this has to be done in cctools (or some equivalent) because
some derivations (noteably LLVM) use the bintools of the stdenv directly
instead of going through the wrapper.

The following tools from LLVM are not used in this derivation:

* LLD - not fully compatible with ld64 yet and potentially too big of a change;
* libtool - not a drop-in replacement yet because it does not support
  linker passthrough, which is needed by xcbuild; and
* install_name_tool - fails when trying to build swift-corefoundation.

If other incompatibilities are found, other tools can be reverted.
However, testing for the stdenv bump has shown the others seem to work
pretty well as replacements.

One final caveat: some tools are not duplicated or linked from cctools.
As a rule of thumb, the actual tools on a Darwin system were used to
determine which ones to link, so there are some differences (e.g., in
names or availability).
---
 pkgs/os-specific/darwin/cctools/llvm.nix | 80 ++++++++++++++++++++++++
 1 file changed, 80 insertions(+)
 create mode 100644 pkgs/os-specific/darwin/cctools/llvm.nix

diff --git a/pkgs/os-specific/darwin/cctools/llvm.nix b/pkgs/os-specific/darwin/cctools/llvm.nix
new file mode 100644
index 000000000000..e3f9283e68d3
--- /dev/null
+++ b/pkgs/os-specific/darwin/cctools/llvm.nix
@@ -0,0 +1,80 @@
+# Create a cctools-compatible bintools that uses equivalent tools from LLVM in place of the ones
+# from cctools when possible.
+
+{ lib, stdenv, makeWrapper, cctools-port, llvmPackages, useLLD ? false }:
+
+let
+  # `lipo` crashes when running the LLVM test suite when building a fat bundle. This is fixed in LLVM 16.
+  # See https://github.com/llvm/llvm-project/issues/59535
+  use_llvm_lipo = lib.versionAtLeast llvmPackages.release_version "16";
+
+  llvm_bins = [
+    "bitcode_strip"
+    "dwarfdump"
+    "nm"
+    "objdump"
+    "otool"
+    "ranlib"
+    "size"
+    "strings"
+    "strip"
+  ] ++ lib.optional use_llvm_lipo "lipo";
+
+  # Only include the tools that LLVM doesn’t provide and that are present normally on Darwin.
+  cctools_bins = [
+    "cmpdylib"
+    "codesign_allocate"
+    "ctf_insert"
+    "install_name_tool"
+    "libtool"
+    "nmedit"
+    "pagestuff"
+    "segedit"
+    "vtool"
+  ] ++ lib.optional (! use_llvm_lipo) "lipo";
+
+  ld_path = if useLLD
+    then "${lib.getBin llvmPackages.lld}/bin/ld64"
+    else "${lib.getBin cctools-port}/bin/ld";
+
+  inherit (stdenv.cc) targetPrefix;
+in
+stdenv.mkDerivation {
+  pname = "cctools-llvm-${if useLLD then "lld" else "ld64"}";
+  version = llvmPackages.release_version;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  outputs = [ "out" "dev" "man" ];
+
+  buildCommand = ''
+    mkdir -p "$out/bin"
+    ln -s "${lib.getDev cctools-port}" "$dev"
+    ln -s "${lib.getMan cctools-port}" "$man" # FIXME
+
+    # Use the clang-integrated assembler instead of using `as` from cctools.
+    makeWrapper "${lib.getBin llvmPackages.clang-unwrapped}/bin/clang" "$out/bin/${targetPrefix}as" \
+      --add-flags "-x assembler -integrated-as -c"
+
+    ln -s "${lib.getBin llvmPackages.bintools-unwrapped}/bin/llvm-ar" "$out/bin/${targetPrefix}ar"
+
+    for tool in ${toString llvm_bins}; do
+      llvmTool=''${tool/_/-}
+      ln -s "${lib.getBin llvmPackages.llvm}/bin/llvm-$llvmTool" "$out/bin/${targetPrefix}$tool"
+    done
+
+    # llvm-libtool-darwin is not yet capable of being a drop-in replacement for libtool when used with xcbuild.
+    # ln -s "${lib.getBin llvmPackages.llvm}/bin/llvm-libtool-darwin" "$out/bin/${targetPrefix}libtool"
+
+    # Don’t use `install_name_tool` from LLVM for now because it causes the build of darwin.CF to fail.
+    # ln -s "${lib.getBin llvmPackages.llvm}/bin/llvm-objcopy" "$out/bin/${targetPrefix}install_name_tool"
+
+    for tool in ${toString cctools_bins}; do
+      ln -s "${lib.getBin cctools-port}/bin/${targetPrefix}$tool" "$out/bin/${targetPrefix}$tool"
+    done
+
+    ln -s "${ld_path}" "$out/bin/${targetPrefix}ld"
+  '';
+
+  passthru = { inherit targetPrefix; };
+}
