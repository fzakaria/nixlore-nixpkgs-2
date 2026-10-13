From: "Greg Hellings" <greg.hellings@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bintools-wrapper: fix llvm windres support
Date: Tue, 13 Oct 2026 15:51:08 +0000
Message-ID: <573638.patch.0d0c02580975@nixpkgs.nixlore.dev>
In-Reply-To: <573638@nixpkgs.nixlore.dev>
References: <573638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573638/commits/0d0c0258097557a0fc2c0f2b393c23a3d5698e03
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

windres when running with LLVM compilers was improperly selecting an
unwrapped version of clang to execute and was thus unable to locate
MinGW headers during cross compiling. This introduces a wrapper which
identifies the prefixed clang wrapper properly while allowing an
override escape hatch when necessary

Fixes #573471
---
 .../bintools-wrapper/default.nix              | 14 ++++++++
 .../bintools-wrapper/llvm-windres-wrapper.sh  | 32 +++++++++++++++++++
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/build-support/bintools-wrapper/llvm-windres-wrapper.sh

diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index 69dc6afc9f93..3ed7bf6b3a17 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -440,6 +440,20 @@ stdenvNoCC.mkDerivation {
         "${bintools_bin}/bin/${targetPrefix}ranlib"
     ''
 
+    ##
+    ## llvm-rc acting as windres can't find the wrapped compiler to
+    ## preprocess resource files with, so point it at the right one.
+    ##
+
+    + optionalString (isLLVM && targetPlatform.isWindows) ''
+      if [ -e $out/bin/${targetPrefix}windres ]; then
+        rm $out/bin/${targetPrefix}windres
+        wrap \
+          ${targetPrefix}windres ${./llvm-windres-wrapper.sh} \
+          "${bintools_bin}/bin/${targetPrefix}windres"
+      fi
+    ''
+
     ##
     ## Extra custom steps
     ##
diff --git a/pkgs/build-support/bintools-wrapper/llvm-windres-wrapper.sh b/pkgs/build-support/bintools-wrapper/llvm-windres-wrapper.sh
new file mode 100644
index 000000000000..5d3abbcf3b0c
--- /dev/null
+++ b/pkgs/build-support/bintools-wrapper/llvm-windres-wrapper.sh
@@ -0,0 +1,32 @@
+#! @shell@
+# shellcheck shell=bash
+
+# llvm-rc, when invoked as windres, preprocesses .rc files with the first
+# unprefixed `clang` it finds on PATH. In nixpkgs that is the unwrapped
+# compiler, which lacks the include paths for the target's Windows headers.
+# Unless the caller chose a preprocessor, use the wrapped compiler instead.
+# It can only be located on PATH at run time, since the cc wrapper depends
+# on this wrapper and not the other way around.
+
+for p in "$@"; do
+    case "$p" in
+        --preprocessor|--preprocessor=*|--no-preprocess)
+            exec @prog@ "$@"
+            ;;
+    esac
+done
+
+for cc in @targetPrefix@clang @targetPrefix@cc; do
+    if ccPath=$(command -v "$cc" 2>/dev/null); then
+        # --preprocessor replaces llvm-rc's whole default command, so its
+        # default preprocessor flags have to be passed again explicitly.
+        exec @prog@ \
+            --preprocessor="$ccPath" \
+            --preprocessor-arg=-E \
+            --preprocessor-arg=-xc \
+            --preprocessor-arg=-DRC_INVOKED \
+            "$@"
+    fi
+done
+
+exec @prog@ "$@"
