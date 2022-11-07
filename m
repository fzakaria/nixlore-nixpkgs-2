From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] tree-sitter: grammar.nix -> build-grammar.nix
Date: Mon, 07 Nov 2022 14:16:02 +0000
Message-ID: <200028.patch.633a8f7c2017@nixpkgs.nixlore.dev>
In-Reply-To: <200028@nixpkgs.nixlore.dev>
References: <200028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200028/commits/633a8f7c20179720caaa6a555dc3c34e37f9481b
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/nvim-treesitter/overrides.nix |  2 +-
 .../parsing/tree-sitter/build-grammar.nix     | 58 +++++++++++++++++++
 .../tools/parsing/tree-sitter/default.nix     |  2 +-
 .../tools/parsing/tree-sitter/grammar.nix     | 58 -------------------
 4 files changed, 60 insertions(+), 60 deletions(-)
 create mode 100644 pkgs/development/tools/parsing/tree-sitter/build-grammar.nix
 delete mode 100644 pkgs/development/tools/parsing/tree-sitter/grammar.nix

diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
index 2b8ba7616ae6..4fe658b8207b 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
@@ -4,7 +4,7 @@ self: super:
 
 let
   generatedGrammars = callPackage ./generated.nix {
-    buildGrammar = callPackage ../../../../../development/tools/parsing/tree-sitter/grammar.nix { };
+    buildGrammar = callPackage ../../../../../development/tools/parsing/tree-sitter/build-grammar.nix { };
   };
 
   generatedDerivations = lib.filterAttrs (_: lib.isDerivation) generatedGrammars;
diff --git a/pkgs/development/tools/parsing/tree-sitter/build-grammar.nix b/pkgs/development/tools/parsing/tree-sitter/build-grammar.nix
new file mode 100644
index 000000000000..a4d8d7324f99
--- /dev/null
+++ b/pkgs/development/tools/parsing/tree-sitter/build-grammar.nix
@@ -0,0 +1,58 @@
+{ stdenv
+, tree-sitter
+, lib
+}:
+
+# Build a parser grammar and put the resulting shared object in `$out/parser`
+
+{
+  # language name
+  language
+  # version of tree-sitter
+, version
+  # source for the language grammar
+, source
+, location ? null
+}:
+
+stdenv.mkDerivation rec {
+
+  pname = "${language}-grammar";
+  inherit version;
+
+  src = if location == null then source else "${source}/${location}";
+
+  buildInputs = [ tree-sitter ];
+
+  dontUnpack = true;
+  dontConfigure = true;
+
+  CFLAGS = [ "-I${src}/src" "-O2" ];
+  CXXFLAGS = [ "-I${src}/src" "-O2" ];
+
+  stripDebugList = [ "parser" ];
+
+  # When both scanner.{c,cc} exist, we should not link both since they may be the same but in
+  # different languages. Just randomly prefer C++ if that happens.
+  buildPhase = ''
+    runHook preBuild
+    if [[ -e "$src/src/scanner.cc" ]]; then
+      $CXX -fPIC -c "$src/src/scanner.cc" -o scanner.o $CXXFLAGS
+    elif [[ -e "$src/src/scanner.c" ]]; then
+      $CC -fPIC -c "$src/src/scanner.c" -o scanner.o $CFLAGS
+    fi
+    $CC -fPIC -c "$src/src/parser.c" -o parser.o $CFLAGS
+    $CXX -shared -o parser *.o
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir $out
+    mv parser $out/
+    if [[ -d "$src/queries" ]]; then
+      cp -r $src/queries $out/
+    fi
+    runHook postInstall
+  '';
+}
diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
index dcc8be0640f4..ce604fa19a7e 100644
--- a/pkgs/development/tools/parsing/tree-sitter/default.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/default.nix
@@ -55,7 +55,7 @@ let
   builtGrammars =
     let
       change = name: grammar:
-        callPackage ./grammar.nix { } {
+        callPackage ./build-grammar.nix { } {
           language = if grammar ? language then grammar.language else name;
           inherit version;
           source = if grammar ? src then grammar.src else fetchGrammar grammar;
diff --git a/pkgs/development/tools/parsing/tree-sitter/grammar.nix b/pkgs/development/tools/parsing/tree-sitter/grammar.nix
deleted file mode 100644
index a4d8d7324f99..000000000000
--- a/pkgs/development/tools/parsing/tree-sitter/grammar.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{ stdenv
-, tree-sitter
-, lib
-}:
-
-# Build a parser grammar and put the resulting shared object in `$out/parser`
-
-{
-  # language name
-  language
-  # version of tree-sitter
-, version
-  # source for the language grammar
-, source
-, location ? null
-}:
-
-stdenv.mkDerivation rec {
-
-  pname = "${language}-grammar";
-  inherit version;
-
-  src = if location == null then source else "${source}/${location}";
-
-  buildInputs = [ tree-sitter ];
-
-  dontUnpack = true;
-  dontConfigure = true;
-
-  CFLAGS = [ "-I${src}/src" "-O2" ];
-  CXXFLAGS = [ "-I${src}/src" "-O2" ];
-
-  stripDebugList = [ "parser" ];
-
-  # When both scanner.{c,cc} exist, we should not link both since they may be the same but in
-  # different languages. Just randomly prefer C++ if that happens.
-  buildPhase = ''
-    runHook preBuild
-    if [[ -e "$src/src/scanner.cc" ]]; then
-      $CXX -fPIC -c "$src/src/scanner.cc" -o scanner.o $CXXFLAGS
-    elif [[ -e "$src/src/scanner.c" ]]; then
-      $CC -fPIC -c "$src/src/scanner.c" -o scanner.o $CFLAGS
-    fi
-    $CC -fPIC -c "$src/src/parser.c" -o parser.o $CFLAGS
-    $CXX -shared -o parser *.o
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    mkdir $out
-    mv parser $out/
-    if [[ -d "$src/queries" ]]; then
-      cp -r $src/queries $out/
-    fi
-    runHook postInstall
-  '';
-}
