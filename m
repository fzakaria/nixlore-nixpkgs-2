From: "oxalica" <oxalicc@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.nvim-treesitter: prefer queries from grammar repo
Date: Mon, 04 Oct 2021 20:01:58 +0000
Message-ID: <140524.patch.b8fdfed39c74@nixpkgs.nixlore.dev>
In-Reply-To: <140524@nixpkgs.nixlore.dev>
References: <140524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140524/commits/b8fdfed39c748a09dd191dc65f823367c2b8c034
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This prevent outdated queries being used when the parser repo is newer
than nvim-treesitter itself like tree-sitter-toml.
---
 .../tools/parsing/tree-sitter/default.nix     |  5 +--
 .../tools/parsing/tree-sitter/grammar.nix     | 18 ++++------
 pkgs/misc/vim-plugins/overrides.nix           | 36 +++++++++++++------
 3 files changed, 36 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
index 0b38d1d8e267..2067f3d08637 100644
--- a/pkgs/development/tools/parsing/tree-sitter/default.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/default.nix
@@ -56,11 +56,12 @@ let
   builtGrammars =
     let
       change = name: grammar:
+        let src = fetchGrammar grammar; in
         callPackage ./grammar.nix { } {
           language = name;
           inherit version;
-          source = fetchGrammar grammar;
-          location = if grammar ? location then grammar.location else null;
+          src = "${src}/${grammar.location or "."}";
+          queriesSrc = "${src}/queries";
         };
       grammars' = (import ./grammars);
       grammars = grammars' //
diff --git a/pkgs/development/tools/parsing/tree-sitter/grammar.nix b/pkgs/development/tools/parsing/tree-sitter/grammar.nix
index d4782b37b6a3..a4a730eac3d8 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammar.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammar.nix
@@ -12,22 +12,15 @@
   # version of tree-sitter
 , version
   # source for the language grammar
-, source
-, location ? null
+, src
+  # queries directory of the language if exists
+, queriesSrc
 }:
 
 stdenv.mkDerivation {
 
   pname = "${language}-grammar";
-  inherit version;
-
-  src =
-    if location == null
-    then
-      source
-    else
-      "${source}/${location}"
-  ;
+  inherit version src queriesSrc;
 
   NIX_CFLAGS_COMPILE = lib.optionalString stdenv.isDarwin "-I${lib.getDev libcxx}/include/c++/v1";
   buildInputs = [ tree-sitter ];
@@ -52,6 +45,9 @@ stdenv.mkDerivation {
     runHook preInstall
     mkdir $out
     mv parser $out/
+    if [[ -d "$queriesSrc" ]]; then
+      cp -r "$queriesSrc" $out/queries
+    fi
     runHook postInstall
   '';
 }
diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
index 3fe11c3a2d88..e2d5d0c5d34a 100644
--- a/pkgs/misc/vim-plugins/overrides.nix
+++ b/pkgs/misc/vim-plugins/overrides.nix
@@ -8,6 +8,7 @@
 , fetchpatch
 , fetchurl
 , substituteAll
+, linkFarm
 
   # Language dependencies
 , python
@@ -483,16 +484,31 @@ self: super: {
   # or for all grammars:
   # pkgs.vimPlugins.nvim-treesitter.withPlugins (_: tree-sitter.allGrammars)
   nvim-treesitter = super.nvim-treesitter.overrideAttrs (old: {
-    passthru.withPlugins =
-      grammarFn: self.nvim-treesitter.overrideAttrs (_: {
-        postPatch =
-          let
-            grammars = tree-sitter.withPlugins grammarFn;
-          in
-          ''
-            rm -r parser
-            ln -s ${grammars} parser
-          '';
+    passthru.withPlugins = grammarFn:
+      self.nvim-treesitter.overrideAttrs (_: {
+        grammars = grammarFn tree-sitter.builtGrammars;
+
+        # FIXME: tree-sitter-dart's queries are older than nvim-treesitter's builtin queries.
+        usePluginBuiltinQueries = [ "dart" ];
+
+        postInstall = old.postInstall or "" + ''
+          for grammar in $grammars; do
+            if [[ ! "$(basename "$grammar")" =~ tree-sitter-(.*)-grammar ]]; then
+              echo "Invalid grammar name: $grammar"
+              exit 1
+            fi
+            grammarName="''${BASH_REMATCH[1]}"
+            grammarName="''${grammarName//-/_}"
+
+            ln -s "$grammar/parser" "$out/parser/$grammarName${stdenv.hostPlatform.extensions.sharedLibrary}"
+
+            # Prefer parser's own up-to-date queries specification. Fallback to
+            # nvim-treesitter's builtin queries if the plugin does not provide one.
+            if [[ -d "$grammar/queries" && " $usePluginBuiltinQueries " != *" $grammarName "* ]]; then
+              cp -rfT "$grammar/queries" "$out/queries/$grammarName"
+            fi
+          done
+        '';
       });
   });
 
