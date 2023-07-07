From: "aabccd021" <aabccd021@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tree-sitter-grammars-wasm: init at 0.20.8
Date: Fri, 07 Jul 2023 03:46:18 +0000
Message-ID: <242004.patch.17ece0e6fdf2@nixpkgs.nixlore.dev>
In-Reply-To: <242004@nixpkgs.nixlore.dev>
References: <242004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242004/commits/17ece0e6fdf272ef038be9c931c3df47a0b724a1
X-GitHub-Login: aabccd021
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a

c
---
 .../tools/parsing/tree-sitter/default.nix     | 35 ++++++++++++++-
 .../parsing/tree-sitter/grammar-wasm.nix      | 45 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 80 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/tools/parsing/tree-sitter/grammar-wasm.nix

diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
index b9d7cfcd6afd..00046c2bd7a4 100644
--- a/pkgs/development/tools/parsing/tree-sitter/default.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/default.nix
@@ -70,6 +70,36 @@ let
     in
     lib.mapAttrs build (grammars);
 
+  buildGrammarWasm = callPackage ./grammar-wasm.nix { };
+
+  builtGrammarsWasm =
+    let
+      buildWasm = name: grammar:
+        buildGrammarWasm {
+          language = grammar.language or name;
+          inherit version;
+          src = grammar.src or (fetchGrammar grammar);
+          location = grammar.location or null;
+          generate = grammar.generate or false;
+          wasmName = grammar.wasmName or grammar.language or
+            (lib.strings.replaceStrings [ "-" ] [ "_" ]
+              (lib.strings.removePrefix "tree-sitter-" name));
+        };
+      grammars' = import ./grammars { inherit lib; } // extraGrammars;
+      grammars = grammars' //
+        { tree-sitter-ocaml = grammars'.tree-sitter-ocaml // { location = "ocaml"; }; } //
+        { tree-sitter-ocaml-interface = grammars'.tree-sitter-ocaml // { location = "interface"; }; } //
+        { tree-sitter-org-nvim = grammars'.tree-sitter-org-nvim // { language = "org"; }; } //
+        { tree-sitter-typescript = grammars'.tree-sitter-typescript // { location = "typescript"; }; } //
+        { tree-sitter-tsx = grammars'.tree-sitter-typescript // { location = "tsx"; }; } //
+        { tree-sitter-markdown = grammars'.tree-sitter-markdown // { location = "tree-sitter-markdown"; }; } //
+        { tree-sitter-markdown-inline = grammars'.tree-sitter-markdown // { language = "markdown_inline"; location = "tree-sitter-markdown-inline"; }; } //
+        { tree-sitter-wing = grammars'.tree-sitter-wing // { location = "libs/tree-sitter-wing"; generate = true; }; };
+      wasmGrammars = grammars //
+        { tree-sitter-ql-dbscheme = grammars.tree-sitter-ql-dbscheme // { wasmName = "dbscheme"; }; };
+    in
+    lib.mapAttrs buildWasm (wasmGrammars);
+
   # Usage:
   # pkgs.tree-sitter.withPlugins (p: [ p.tree-sitter-c p.tree-sitter-java ... ])
   #
@@ -140,11 +170,12 @@ rustPlatform.buildRustPackage {
     updater = {
       inherit update-all-grammars;
     };
-    inherit grammars buildGrammar builtGrammars withPlugins allGrammars;
+    inherit grammars buildGrammar builtGrammars builtGrammarsWasm withPlugins allGrammars;
 
     tests = {
       # make sure all grammars build
       builtGrammars = lib.recurseIntoAttrs builtGrammars;
+      builtGrammarsWasm = lib.recurseIntoAttrs builtGrammarsWasm;
     };
   };
 
@@ -163,6 +194,6 @@ rustPlatform.buildRustPackage {
       * Dependency-free so that the runtime library (which is written in pure C) can be embedded in any application
     '';
     license = licenses.mit;
-    maintainers = with maintainers; [ oxalica Profpatsch ];
+    maintainers = with maintainers; [ oxalica Profpatsch aabccd021 ];
   };
 }
diff --git a/pkgs/development/tools/parsing/tree-sitter/grammar-wasm.nix b/pkgs/development/tools/parsing/tree-sitter/grammar-wasm.nix
new file mode 100644
index 000000000000..7ae0d56b5b98
--- /dev/null
+++ b/pkgs/development/tools/parsing/tree-sitter/grammar-wasm.nix
@@ -0,0 +1,45 @@
+{ stdenv
+, nodejs
+, tree-sitter
+, lib
+, emscripten
+}:
+
+{ language
+, version
+, src
+, wasmName
+, location ? null
+, generate ? false
+, ...
+}@args:
+
+stdenv.mkDerivation ({
+  pname = "${language}-grammar-wasm";
+
+  inherit src version;
+
+  nativeBuildInputs = [
+    emscripten
+    tree-sitter
+  ] ++ lib.lists.optional generate nodejs;
+
+  configurePhase = lib.optionalString (location != null) ''
+    cd ${location}
+  '' + lib.optionalString generate ''
+    tree-sitter generate
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+    tree-sitter build-wasm
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir $out
+    cp tree-sitter-${wasmName}.wasm $out
+    runHook postInstall
+  '';
+} // removeAttrs args [ "language" "wasmName" "location" ])
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c9847af05129..02a6065b5b2f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19848,6 +19848,8 @@ with pkgs;
 
   tree-sitter-grammars = recurseIntoAttrs tree-sitter.builtGrammars;
 
+  tree-sitter-grammars-wasm = recurseIntoAttrs tree-sitter.builtGrammarsWasm;
+
   trellis = callPackage ../development/embedded/fpga/trellis { };
 
   ttyd = callPackage ../servers/ttyd { };
