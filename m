From: "Phillip Cloud" <cpcloud@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tensorflow-lite: use fetchpatch instead of storing in the repo
Date: Fri, 11 Jun 2021 15:41:18 +0000
Message-ID: <126609.patch.7c667377e70d@nixpkgs.nixlore.dev>
In-Reply-To: <126609@nixpkgs.nixlore.dev>
References: <126609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126609/commits/7c667377e70db172db86eea2249130a58ca32fab
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/tensorflow-lite/default.nix        | 13 ++++++++++++-
 .../include-schema-conversion-utils-source.patch    | 12 ------------
 2 files changed, 12 insertions(+), 13 deletions(-)
 delete mode 100644 pkgs/development/libraries/science/math/tensorflow-lite/include-schema-conversion-utils-source.patch

diff --git a/pkgs/development/libraries/science/math/tensorflow-lite/default.nix b/pkgs/development/libraries/science/math/tensorflow-lite/default.nix
index bbfafe7f065e..d1907afdc4ee 100644
--- a/pkgs/development/libraries/science/math/tensorflow-lite/default.nix
+++ b/pkgs/development/libraries/science/math/tensorflow-lite/default.nix
@@ -77,7 +77,18 @@ stdenv.mkDerivation rec {
   };
 
   patches = [
-    ./include-schema-conversion-utils-source.patch
+    # TODO: replace these with the upstream patch as soon as
+    # https://github.com/tensorflow/tensorflow/pull/50240 is merged
+    (fetchpatch {
+      name = "include-schema-conversion-utils-source.patch";
+      url = "https://github.com/cpcloud/tensorflow/commit/5bf9c77ee994f1bc0b98a925f35dbaa3c7b3a11b.patch";
+      sha256 = "0m92c6ahy9pxs6pcrhfjk6lpkva650kv0ypyl7sykq4ghaycm4xk";
+    })
+    (fetchpatch {
+      name = "alphabetize-schema-sources.patch";
+      url = "https://github.com/cpcloud/tensorflow/commit/567e05a4582920ff0523615dcbe8ca4d325ce332.patch";
+      sha256 = "1yw011wxbqd3gvv58digmnidrbj3h4r6y9hnb6dgrrglpgb4yrps";
+    })
   ];
 
   buildInputs = [ zlib flatbuffers ];
diff --git a/pkgs/development/libraries/science/math/tensorflow-lite/include-schema-conversion-utils-source.patch b/pkgs/development/libraries/science/math/tensorflow-lite/include-schema-conversion-utils-source.patch
deleted file mode 100644
index 97cef726d3ed..000000000000
--- a/pkgs/development/libraries/science/math/tensorflow-lite/include-schema-conversion-utils-source.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/tensorflow/lite/tools/make/Makefile b/tensorflow/lite/tools/make/Makefile
-index de4b4dabc1b..e9cd6ff69a3 100644
---- a/tensorflow/lite/tools/make/Makefile
-+++ b/tensorflow/lite/tools/make/Makefile
-@@ -140,6 +140,7 @@ $(wildcard tensorflow/lite/core/api/*.cc) \
- $(wildcard tensorflow/lite/delegates/interpreter_utils.cc) \
- $(wildcard tensorflow/lite/experimental/resource/*.cc) \
- $(wildcard tensorflow/lite/schema/schema_utils.cc) \
-+$(wildcard tensorflow/lite/schema/schema_conversion_utils.cc) \
- $(wildcard tensorflow/lite/tools/make/downloads/ruy/ruy/*.cc)
- ifeq ($(TFLITE_HAVE_CPUINFO),true)
- CORE_CC_ALL_SRCS += \
