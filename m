From: "myul" <hdx0729@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sherpa-onnx: 1.13.8 -> 2.0.4
Date: Sat, 28 Nov 2026 06:37:40 +0000
Message-ID: <594460.patch.2605b8659f2c@nixpkgs.nixlore.dev>
In-Reply-To: <594460@nixpkgs.nixlore.dev>
References: <594460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594460/commits/2605b8659f2c5181b768592b60f7721032f5a204
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream removed the espeak-ng/piper-phonemize TTS stack, and with it the
reason for espeak.patch: it only silenced -Werror=format-security in code
sherpa-onnx no longer builds. Piper models now take phonemes from outside
the library, so record that under backward incompatibilities.

The FetchContent dependency set changed as well. kaldi-hmm-gmm,
kaldi-native-io and utf8proc are new, kaldi-native-fbank, kaldifst and
kaldi-decoder moved, and cargs only came in through espeak-ng. The cached
archives are copied into the source root under the exact filenames CMake
probes, so kaldi_native_io keeps its underscore.

2.0.4 bumps kaldi-native-fbank to 1.23.3, kaldi-hmm-gmm to 1.4.0,
kaldifst to 1.9.2, kaldi-decoder to 0.6.5 and the openfst snapshot to
v1.8.5-2026-11-21.

kaldi_native_io runs find_package(Python3 COMPONENTS Interpreter REQUIRED)
even with the bindings disabled, so keep Python in nativeBuildInputs
unconditionally. utf8proc is already packaged; pass its source through
FETCHCONTENT_SOURCE_DIR_UTF8PROC instead of downloading a second copy.

https://github.com/k2-fsa/sherpa-onnx/releases/tag/v2.0.4

Assisted-by: Codex CLI 0.174.0 (model auto/deepseek-v4.1-flash)
---
 doc/release-notes/rl-2705.section.md     |  2 +
 pkgs/by-name/sh/sherpa-onnx/espeak.patch | 18 ------
 pkgs/by-name/sh/sherpa-onnx/package.nix  | 72 ++++++++++--------------
 3 files changed, 31 insertions(+), 61 deletions(-)
 delete mode 100644 pkgs/by-name/sh/sherpa-onnx/espeak.patch

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 1398cd082f29..86674ad4014d 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -46,6 +46,8 @@
 
 - `suitesparse` no longer builds GraphBLAS, LAGraph and Mongoose. Use `suitesparse-graphblas`, `suitesparse-lagraph` and `mongoose` instead.
 
+- `sherpa-onnx` has been updated to 2.0, which no longer embeds espeak-ng and piper-phonemize. Text-to-speech callers that relied on piper models have to phonemize outside the library and pass `phoneme_codepoints` or `tokens` instead of `text`.
+
 - The default Android NDK version has been raised to 30, and the default SDK version to 37.
   NDK 27 has been removed, as it is end‐of‐life.
 
diff --git a/pkgs/by-name/sh/sherpa-onnx/espeak.patch b/pkgs/by-name/sh/sherpa-onnx/espeak.patch
deleted file mode 100644
index 32ab4c2701d2..000000000000
--- a/pkgs/by-name/sh/sherpa-onnx/espeak.patch
+++ /dev/null
@@ -1,18 +0,0 @@
-diff --git a/cmake/espeak-ng-for-piper.cmake b/cmake/espeak-ng-for-piper.cmake
-index b54a0a6..3576360 100644
---- a/cmake/espeak-ng-for-piper.cmake
-+++ b/cmake/espeak-ng-for-piper.cmake
-@@ -108,11 +108,13 @@ function(download_espeak_ng_for_piper)
-       -Wno-format-truncation
-       -Wno-uninitialized
-       -Wno-format
-+      -Wno-error=format-security
-     )
-
-     if(TARGET espeak-ng-bin)
-       target_compile_options(espeak-ng-bin PRIVATE
-         -Wno-unused-result
-+        -Wno-error=format-security
-       )
-     endif()
-   endif()
diff --git a/pkgs/by-name/sh/sherpa-onnx/package.nix b/pkgs/by-name/sh/sherpa-onnx/package.nix
index fd1b563ec81b..d5cfd9a15299 100644
--- a/pkgs/by-name/sh/sherpa-onnx/package.nix
+++ b/pkgs/by-name/sh/sherpa-onnx/package.nix
@@ -5,7 +5,7 @@
   fetchFromGitHub,
   fetchurl,
   cmake,
-  python3Packages ? { },
+  python3Packages,
   nix-update-script,
   runCommand,
 
@@ -16,6 +16,7 @@
   kissfft,
   nlohmann_json,
   onnxruntime,
+  utf8proc,
 
   # optional features
   cudaSupport ? config.cudaSupport,
@@ -30,59 +31,52 @@ let
   # instead of trying to download them (which fails in the sandbox).
   cache = [
     {
-      name = "espeak-ng-ed530aa113046142eb5115cf2fc9157854d0ffe1.zip";
+      name = "kaldi-native-fbank-1.23.3.tar.gz";
       src = fetchurl {
-        url = "https://github.com/csukuangfj/espeak-ng/archive/ed530aa113046142eb5115cf2fc9157854d0ffe1.zip";
-        hash = "sha256-5OJiy+NPf+IfkfG6M5fyco4fMOr7rnhT8rdTqe0T8N0=";
+        url = "https://github.com/csukuangfj/kaldi-native-fbank/archive/refs/tags/v1.23.3.tar.gz";
+        hash = "sha256-HxS0JtqHAbbhSs9scudRf0JxDXI53Cho5mELj8Rq5LA=";
       };
     }
     {
-      name = "kaldi-native-fbank-1.22.3.tar.gz";
+      name = "kaldi-hmm-gmm-1.4.0.tar.gz";
       src = fetchurl {
-        url = "https://github.com/csukuangfj/kaldi-native-fbank/archive/refs/tags/v1.22.3.tar.gz";
-        hash = "sha256-kXbMZvx84e34XPNVsG4yDFfbYpffdCd/V1GDRoiTz2E=";
+        url = "https://github.com/csukuangfj/kaldi-hmm-gmm/archive/refs/tags/v1.4.0.tar.gz";
+        hash = "sha256-i/Di4T/p8qjSSsbMjsdLq6Ln2X2+ddprJzOwczsC1Zs=";
       };
     }
     {
-      name = "simple-sentencepiece-0.7.tar.gz";
+      name = "kaldi_native_io-1.23.2.tar.gz";
       src = fetchurl {
-        url = "https://github.com/pkufool/simple-sentencepiece/archive/refs/tags/v0.7.tar.gz";
-        hash = "sha256-F0ioIgYKNbqp9mCfhO/I61TcDnS57OPYI2e3EZ/cda8=";
+        url = "https://github.com/csukuangfj/kaldi_native_io/archive/refs/tags/v1.23.2.tar.gz";
+        hash = "sha256-jA6t06otnK/mLoLC4wdaV7xBysfoP5VTZxQT8HsHBCY=";
       };
     }
     {
-      name = "kaldifst-1.8.0.tar.gz";
-      src = fetchurl {
-        url = "https://github.com/k2-fsa/kaldifst/archive/refs/tags/v1.8.0.tar.gz";
-        hash = "sha256-PyR7flokCQcSAvXivGIABg9mcowKNEPAOSOtJyPgQLM=";
-      };
-    }
-    {
-      name = "kaldi-decoder-0.3.0.tar.gz";
+      name = "simple-sentencepiece-0.7.tar.gz";
       src = fetchurl {
-        url = "https://github.com/k2-fsa/kaldi-decoder/archive/refs/tags/v0.3.0.tar.gz";
-        hash = "sha256-ufNM+0/TsTRBAO6tee9NN6oVliJ0ueMFbeNFAh92obA=";
+        url = "https://github.com/pkufool/simple-sentencepiece/archive/refs/tags/v0.7.tar.gz";
+        hash = "sha256-F0ioIgYKNbqp9mCfhO/I61TcDnS57OPYI2e3EZ/cda8=";
       };
     }
     {
-      name = "cargs-1.0.3.tar.gz";
+      name = "kaldifst-1.9.2.tar.gz";
       src = fetchurl {
-        url = "https://github.com/likle/cargs/archive/refs/tags/v1.0.3.tar.gz";
-        hash = "sha256-3bolvTXpxsdbxwbBJgAbjOjghNQO83BQ5qppY+g264s=";
+        url = "https://github.com/k2-fsa/kaldifst/archive/refs/tags/v1.9.2.tar.gz";
+        hash = "sha256-gAfP3nlPbF4ofQ5eInU8HPNQPJsCUS+81txddeW0H6I=";
       };
     }
     {
-      name = "piper-phonemize-f3ff95afc03640bc1399e113e83361192a2fafb4.zip";
+      name = "kaldi-decoder-0.6.5.tar.gz";
       src = fetchurl {
-        url = "https://github.com/csukuangfj/piper-phonemize/archive/f3ff95afc03640bc1399e113e83361192a2fafb4.zip";
-        hash = "sha256-2cyk4r3H1t2N/7lqRmgoPb0/d6nBlKPlMMHo66lAal0=";
+        url = "https://github.com/k2-fsa/kaldi-decoder/archive/refs/tags/v0.6.5.tar.gz";
+        hash = "sha256-Bf9LA1Drbhj2cNDHiQOzxdq0NuQyHf/ZDvFPJuptfIU=";
       };
     }
     {
-      name = "openfst-1.8.5-2026-07-09.tar.gz";
+      name = "openfst-1.8.5-2026-11-21.tar.gz";
       src = fetchurl {
-        url = "https://github.com/csukuangfj/openfst/archive/refs/tags/v1.8.5-2026-07-09.tar.gz";
-        hash = "sha256-L/cSoylS/LAdNREhpryMz0/cayqgbOjfKzCV3t1RjA4=";
+        url = "https://github.com/csukuangfj/openfst/archive/refs/tags/v1.8.5-2026-11-21.tar.gz";
+        hash = "sha256-nqCQ/ZsXz07fvEerSfBkXRtw60jNIQR8GJdQnDeanvE=";
       };
     }
     {
@@ -112,7 +106,7 @@ let
 
   # Use the same yesno TDNN model and audio sample as upstream's offline CTC test,
   # pinned to a Hugging Face repository commit:
-  # https://github.com/k2-fsa/sherpa-onnx/blob/v1.13.8/.github/scripts/test-offline-ctc.sh
+  # https://github.com/k2-fsa/sherpa-onnx/blob/v2.0.4/.github/scripts/test-offline-ctc.sh
   yesnoModelRev = "93a6f1d8f477397fc607a6cb151bff7a68c28589";
   yesnoModelUrl = "https://huggingface.co/csukuangfj/sherpa-onnx-tdnn-yesno/resolve/${yesnoModelRev}";
   yesnoModel = fetchurl {
@@ -130,7 +124,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "sherpa-onnx";
-  version = "1.13.8";
+  version = "2.0.4";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -139,26 +133,17 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "k2-fsa";
     repo = "sherpa-onnx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yAkjeRJXSiGW7Pr6cmHKUeYiWZyd88raEMdaJvYhQLM=";
+    hash = "sha256-b0Rr79x/vka8FLq3W0mJ61JOZFEiNskkXOzkRrQ4TnY=";
   };
 
   outputs = [ "out" ] ++ lib.optionals pythonSupport [ "python" ];
 
   separateDebugInfo = true;
 
-  patches = [
-    ./espeak.patch
-  ];
-
   nativeBuildInputs = [
     cmake
-  ]
-  ++ lib.optionals pythonSupport (
-    with python3Packages;
-    [
-      python
-    ]
-  );
+    python3Packages.python
+  ];
 
   buildInputs = [
     onnxruntime
@@ -196,6 +181,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_EIGEN" "${eigen_5.src}")
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_GOOGLETEST" "${gtest.src}")
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_KISSFFT" "${kissfft.src}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_UTF8PROC" "${utf8proc.src}")
     "-Wno-dev"
   ]
   ++ lib.optionals pythonSupport [
