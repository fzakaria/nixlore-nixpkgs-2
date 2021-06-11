From: "Phillip Cloud" <cpcloud@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tensorflow-lite: add missing source file
Date: Fri, 11 Jun 2021 15:41:17 +0000
Message-ID: <126609.patch.aba4a3607bd1@nixpkgs.nixlore.dev>
In-Reply-To: <126609@nixpkgs.nixlore.dev>
References: <126609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126609/commits/aba4a3607bd14c526b905c4936a377a0ce7a137c
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/tensorflow-lite/default.nix         |  4 ++++
 .../include-schema-conversion-utils-source.patch     | 12 ++++++++++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/development/libraries/science/math/tensorflow-lite/include-schema-conversion-utils-source.patch

diff --git a/pkgs/development/libraries/science/math/tensorflow-lite/default.nix b/pkgs/development/libraries/science/math/tensorflow-lite/default.nix
index 848a07dc4563..bbfafe7f065e 100644
--- a/pkgs/development/libraries/science/math/tensorflow-lite/default.nix
+++ b/pkgs/development/libraries/science/math/tensorflow-lite/default.nix
@@ -76,6 +76,10 @@ stdenv.mkDerivation rec {
     sha256 = "1jdw2i1rq06zqd6aabh7bbm0avsg4pygnfmd7gviv0blhih9054l";
   };
 
+  patches = [
+    ./include-schema-conversion-utils-source.patch
+  ];
+
   buildInputs = [ zlib flatbuffers ];
 
   dontConfigure = true;
diff --git a/pkgs/development/libraries/science/math/tensorflow-lite/include-schema-conversion-utils-source.patch b/pkgs/development/libraries/science/math/tensorflow-lite/include-schema-conversion-utils-source.patch
new file mode 100644
index 000000000000..97cef726d3ed
--- /dev/null
+++ b/pkgs/development/libraries/science/math/tensorflow-lite/include-schema-conversion-utils-source.patch
@@ -0,0 +1,12 @@
+diff --git a/tensorflow/lite/tools/make/Makefile b/tensorflow/lite/tools/make/Makefile
+index de4b4dabc1b..e9cd6ff69a3 100644
+--- a/tensorflow/lite/tools/make/Makefile
++++ b/tensorflow/lite/tools/make/Makefile
+@@ -140,6 +140,7 @@ $(wildcard tensorflow/lite/core/api/*.cc) \
+ $(wildcard tensorflow/lite/delegates/interpreter_utils.cc) \
+ $(wildcard tensorflow/lite/experimental/resource/*.cc) \
+ $(wildcard tensorflow/lite/schema/schema_utils.cc) \
++$(wildcard tensorflow/lite/schema/schema_conversion_utils.cc) \
+ $(wildcard tensorflow/lite/tools/make/downloads/ruy/ruy/*.cc)
+ ifeq ($(TFLITE_HAVE_CPUINFO),true)
+ CORE_CC_ALL_SRCS += \
