From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wabt: 1.0.41 -> 1.0.42
Date: Sun, 13 Dec 2026 07:11:05 +0000
Message-ID: <601721.patch.62d2561c7ffb@nixpkgs.nixlore.dev>
In-Reply-To: <601721@nixpkgs.nixlore.dev>
References: <601721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601721/commits/62d2561c7ffbbc2217062e011a01ab1166f71c96
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable checks and adopt

Assisted-by: Codex (GPT-6.3-Astra)
---
 doc/release-notes/rl-2705.section.md |  2 ++
 pkgs/by-name/wa/wabt/package.nix     | 46 ++++++++++++++++++----------
 2 files changed, 31 insertions(+), 17 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index bb757c7658de..83b4f42dc686 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -21,6 +21,8 @@
 
 - `dotnet-{sdk,runtime,aspnetcore}` have been updated from version 8 to 10, to match the current LTS release.
 
+- `wabt` 1.0.42 [removed `wasm-decompile`](https://github.com/WebAssembly/wabt/pull/2769). The C++ library now requires C++20.
+
 - `mangohud` now names its Vulkan layers as upstream does, `VK_LAYER_MANGOHUD_overlay_x86_64` and `VK_LAYER_MANGOHUD_overlay_x86`, instead of `VK_LAYER_MANGOHUD_overlay_64_x86_64` and `VK_LAYER_MANGOHUD_overlay_32_x86`.
   Configurations that name these layers in `VK_INSTANCE_LAYERS`, `VK_LOADER_LAYERS_ENABLE`, `VK_LOADER_LAYERS_DISABLE` or a Vulkan loader settings file need the new names.
 
diff --git a/pkgs/by-name/wa/wabt/package.nix b/pkgs/by-name/wa/wabt/package.nix
index eb85ba6a35a0..1490169a9c41 100644
--- a/pkgs/by-name/wa/wabt/package.nix
+++ b/pkgs/by-name/wa/wabt/package.nix
@@ -3,45 +3,57 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  gtest,
+  python3,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wabt";
-  version = "1.0.41";
+  version = "1.0.42";
 
   src = fetchFromGitHub {
     owner = "WebAssembly";
     repo = "wabt";
     tag = finalAttrs.version;
-    hash = "sha256-WcSFrVrZBr6ITskBUuD7rQvIPOiAW6VCrhXr1QroFHg=";
+    hash = "sha256-33XpYt42Jw2xfwBR64jVI3VYVIKD1YjND9SSI6CdkaM=";
     fetchSubmodules = true;
   };
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   nativeBuildInputs = [ cmake ];
+
   cmakeFlags = [
-    "-DBUILD_TESTS=OFF"
-    "-DCMAKE_PROJECT_VERSION=${finalAttrs.version}"
+    (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck)
+    (lib.cmakeBool "BUILD_LIBWASM" finalAttrs.finalPackage.doCheck)
+    (lib.cmakeBool "USE_SYSTEM_GTEST" true)
   ];
 
+  preConfigure = lib.optionalString finalAttrs.finalPackage.doCheck ''
+    cmakeFlagsArray+=("-DWABT_RUN_TESTS_ARGS=-j$NIX_BUILD_CORES")
+  '';
+
+  # The C API tests require libwasm, which is always built as a shared library.
+  doCheck = !stdenv.hostPlatform.isStatic;
+  nativeCheckInputs = [ python3 ];
+  checkInputs = [ gtest ];
+
   meta = {
     description = "WebAssembly Binary Toolkit";
     longDescription = ''
-      WABT (pronounced "wabbit") is a suite of tools for WebAssembly, including:
-       * wat2wasm: translate from WebAssembly text format to the WebAssembly
-         binary format
-       * wasm2wat: the inverse of wat2wasm, translate from the binary format
-         back to the text format (also known as a .wat)
-       * wasm-objdump: print information about a wasm binary. Similar to
-         objdump.
-       * wasm-interp: decode and run a WebAssembly binary file using a
-         stack-based interpreter
-       * wat-desugar: parse .wat text form as supported by the spec interpreter
-         (s-expressions, flat syntax, or mixed) and print "canonical" flat
-         format
-       * wasm2c: convert a WebAssembly binary file to a C source and header
+      WABT is a suite of tools for WebAssembly. It can translate between
+      the text and binary formats, validate and interpret modules, inspect
+      binaries, and convert WebAssembly to C.
+
+      The tools are designed for integration into other toolchains and aim
+      to preserve every instruction when converting a module from binary
+      to text and back.
     '';
     homepage = "https://github.com/WebAssembly/wabt";
+    changelog = "https://github.com/WebAssembly/wabt/releases/tag/${finalAttrs.version}";
     license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ iamanaws ];
     platforms = lib.platforms.unix;
   };
 })
