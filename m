From: "Andrew Childs" <lorne@cons.org.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] darwin.print-reexports: drop; use rewrite-tbd instead
Date: Tue, 19 Jul 2022 14:08:44 +0000
Message-ID: <182094.patch.8e24473ce4e5@nixpkgs.nixlore.dev>
In-Reply-To: <182094@nixpkgs.nixlore.dev>
References: <182094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182094/commits/8e24473ce4e58d0538c0e23ee048f0fb65a3612d
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/print-reexports/default.nix        |  17 --
 .../os-specific/darwin/print-reexports/main.c | 213 ------------------
 .../darwin/print-reexports/setup-hook.sh      |  19 --
 pkgs/stdenv/darwin/default.nix                |   5 -
 pkgs/top-level/darwin-packages.nix            |   2 -
 5 files changed, 256 deletions(-)
 delete mode 100644 pkgs/os-specific/darwin/print-reexports/default.nix
 delete mode 100644 pkgs/os-specific/darwin/print-reexports/main.c
 delete mode 100644 pkgs/os-specific/darwin/print-reexports/setup-hook.sh

diff --git a/pkgs/os-specific/darwin/print-reexports/default.nix b/pkgs/os-specific/darwin/print-reexports/default.nix
deleted file mode 100644
index 740bcb48ef59..000000000000
--- a/pkgs/os-specific/darwin/print-reexports/default.nix
+++ /dev/null
@@ -1,17 +0,0 @@
-{ lib, stdenv, libyaml }:
-
-stdenv.mkDerivation {
-  name = "print-reexports";
-  src = lib.sourceFilesBySuffices ./. [".c"];
-
-  buildInputs = [ libyaml ];
-
-  buildPhase = ''
-    $CC -lyaml -o print-reexports main.c
-  '';
-
-  installPhase = ''
-    mkdir -p $out/bin
-    mv print-reexports $out/bin
-  '';
-}
diff --git a/pkgs/os-specific/darwin/print-reexports/main.c b/pkgs/os-specific/darwin/print-reexports/main.c
deleted file mode 100644
index e6ff527da966..000000000000
--- a/pkgs/os-specific/darwin/print-reexports/main.c
+++ /dev/null
@@ -1,213 +0,0 @@
-/**
- * Display the list of re-exported libraries from a TAPI v2 .tbd file, one per
- * line on stdout.
- *
- * TAPI files are the equivalent of library files for the purposes of linking.
- * Like dylib files, they may re-export other libraries. In upstream usage
- * these refer to the absolute paths of dylibs, and are resolved to .tbd files
- * in combination with the syslibroot option. In nixpkgs, the .tbd files refer
- * directly to other .tbd files without a syslibroot. Note that each .tbd file
- * contains an install name, so the re-exported path does not affect the final
- * result.
- *
- * In nixpkgs each framework is a distinct store path and some frameworks
- * re-export other frameworks. The re-exported names are rewritten to refer to
- * the store paths of dependencies via textual substitution. This utility is
- * used to emit every file that is listed as a re-exported library, which
- * allows the framework builder to verify their existence.
- */
-
-#include <stdio.h>
-#include <sys/errno.h>
-#include <yaml.h>
-
-#define LOG(str, ...) fprintf(stderr, "%s", str)
-
-#define LOGF(...) fprintf(stderr, __VA_ARGS__)
-
-static yaml_node_t *get_mapping_entry(yaml_document_t *document, yaml_node_t *mapping, const char *name) {
-  if (!mapping) {
-    fprintf(stderr, "get_mapping_entry: mapping is null\n");
-    return NULL;
-  }
-
-  for (
-      yaml_node_pair_t *pair = mapping->data.mapping.pairs.start;
-      pair < mapping->data.mapping.pairs.top;
-      ++pair
-  ) {
-    yaml_node_t *key = yaml_document_get_node(document, pair->key);
-
-    if (!key) {
-      LOGF("key (%d) is null\n", pair->key);
-      return NULL;
-    }
-
-    if (key->type != YAML_SCALAR_NODE) {
-      LOG("get_mapping_entry: key is not a scalar\n");
-      return NULL;
-    }
-
-    if (strncmp((const char *)key->data.scalar.value, name, key->data.scalar.length) != 0) {
-      continue;
-    }
-
-    return yaml_document_get_node(document, pair->value);
-  }
-
-  return NULL;
-}
-
-static int emit_reexports_v2(yaml_document_t *document) {
-  yaml_node_t *root = yaml_document_get_root_node(document);
-
-  yaml_node_t *exports = get_mapping_entry(document, root, "exports");
-
-  if (!exports) {
-    return 1;
-  }
-
-  if (exports->type != YAML_SEQUENCE_NODE) {
-    LOG("value is not a sequence\n");
-    return 0;
-  }
-
-  for (
-      yaml_node_item_t *export = exports->data.sequence.items.start;
-      export < exports->data.sequence.items.top;
-      ++export
-  ) {
-    yaml_node_t *export_node = yaml_document_get_node(document, *export);
-
-    yaml_node_t *reexports = get_mapping_entry(document, export_node, "re-exports");
-
-    if (!reexports) {
-      continue;
-    }
-
-    if (reexports->type != YAML_SEQUENCE_NODE) {
-      LOG("re-exports is not a sequence\n");
-      return 0;
-    }
-
-    for (
-        yaml_node_item_t *reexport = reexports->data.sequence.items.start;
-        reexport < reexports->data.sequence.items.top;
-        ++reexport
-    ) {
-      yaml_node_t *val = yaml_document_get_node(document, *reexport);
-
-      if (val->type != YAML_SCALAR_NODE) {
-        LOG("item is not a scalar\n");
-        return 0;
-      }
-
-      fwrite(val->data.scalar.value, val->data.scalar.length, 1, stdout);
-      putchar('\n');
-    }
-  }
-
-  return 1;
-}
-
-static int emit_reexports_v4(yaml_document_t *document) {
-  yaml_node_t *root = yaml_document_get_root_node(document);
-  yaml_node_t *reexports = get_mapping_entry(document, root, "reexported-libraries");
-
-  if (!reexports) {
-    return 1;
-  }
-
-  if (reexports->type != YAML_SEQUENCE_NODE) {
-    LOG("value is not a sequence\n");
-    return 0;
-  }
-
-  for (
-      yaml_node_item_t *entry = reexports->data.sequence.items.start;
-      entry < reexports->data.sequence.items.top;
-      ++entry
-  ) {
-    yaml_node_t *entry_node = yaml_document_get_node(document, *entry);
-
-    yaml_node_t *libs = get_mapping_entry(document, entry_node, "libraries");
-
-    if (!libs) {
-      continue;
-    }
-
-    if (libs->type != YAML_SEQUENCE_NODE) {
-      LOG("libraries is not a sequence\n");
-      return 0;
-    }
-
-    for (
-        yaml_node_item_t *lib = libs->data.sequence.items.start;
-        lib < libs->data.sequence.items.top;
-        ++lib
-    ) {
-      yaml_node_t *val = yaml_document_get_node(document, *lib);
-
-      if (val->type != YAML_SCALAR_NODE) {
-        LOG("item is not a scalar\n");
-        return 0;
-      }
-
-      fwrite(val->data.scalar.value, val->data.scalar.length, 1, stdout);
-      putchar('\n');
-    }
-  }
-
-  return 1;
-}
-
-int main(int argc, char **argv) {
-  int result = 0;
-
-  if (argc != 2) {
-    fprintf(stderr, "Invalid usage\n");
-    result = 2;
-    goto done;
-  }
-
-  FILE *f = fopen(argv[1], "r");
-  if (!f) {
-    perror("opening input file");
-    result = errno;
-    goto done;
-  }
-
-  yaml_parser_t yaml_parser;
-  if (!yaml_parser_initialize(&yaml_parser)) {
-    fprintf(stderr, "Failed to initialize yaml parser\n");
-    result = 1;
-    goto err_file;
-  }
-
-  yaml_parser_set_input_file(&yaml_parser, f);
-
-  yaml_document_t yaml_document;
-
-  if(!yaml_parser_load(&yaml_parser, &yaml_document)) {
-    fprintf(stderr, "Failed to load yaml file\n");
-    result = 1;
-    goto err_yaml;
-  }
-
-  // Try both, only fail if one reports an error.  A lack of re-exports is not
-  // considered an error.
-  int ok = 1;
-  ok = ok && emit_reexports_v2(&yaml_document);
-  ok = ok && emit_reexports_v4(&yaml_document);
-
-  result = !ok;
-
-err_yaml:
-  yaml_parser_delete(&yaml_parser);
-
-err_file:
-  fclose(f);
-
-done:
-  return result;
-}
diff --git a/pkgs/os-specific/darwin/print-reexports/setup-hook.sh b/pkgs/os-specific/darwin/print-reexports/setup-hook.sh
deleted file mode 100644
index 9efb00aeb4dc..000000000000
--- a/pkgs/os-specific/darwin/print-reexports/setup-hook.sh
+++ /dev/null
@@ -1,19 +0,0 @@
-fixupOutputHooks+=('checkTbdReexports')
-
-checkTbdReexports() {
-  local dir="$1"
-
-  while IFS= read -r -d $'\0' tbd; do
-    echo "checkTbdRexports: checking re-exports in $tbd"
-    while read -r target; do
-      local expected="${target%.dylib}.tbd"
-      if ! [ -e "$expected" ]; then
-        echo -e "Re-export missing:\n\t'$target'\n\t(expected '$expected')"
-        echo -e "While processing\n\t'$tbd'"
-        exit 1
-      else
-        echo "Re-exported target '$target' ok"
-      fi
-    done < <(print-reexports "$tbd")
-  done < <(find $prefix -type f -name '*.tbd' -print0)
-}
diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 768d4f6ed3ca..1636dd4c6eb4 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -252,11 +252,6 @@ rec {
            ln -s ${bootstrapTools}/bin/codesign $out/bin
         '';
 
-        print-reexports = self.runCommandLocal "bootstrap-stage0-print-reexports" { } ''
-          mkdir -p $out/bin
-          ln -s ${bootstrapTools}/bin/print-reexports $out/bin
-        '';
-
         rewrite-tbd = self.runCommandLocal "bootstrap-stage0-rewrite-tbd" { } ''
           mkdir -p $out/bin
           ln -s ${bootstrapTools}/bin/rewrite-tbd $out/bin
diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
index a62499d09813..63c6ff2e8f0a 100644
--- a/pkgs/top-level/darwin-packages.nix
+++ b/pkgs/top-level/darwin-packages.nix
@@ -104,8 +104,6 @@ impure-cmds // appleSourcePackages // chooseLibs // {
 
   darwin-stubs = callPackage ../os-specific/darwin/darwin-stubs { };
 
-  print-reexports = callPackage ../os-specific/darwin/print-reexports { };
-
   rewrite-tbd = callPackage ../os-specific/darwin/rewrite-tbd { };
 
   checkReexportsHook = pkgs.makeSetupHook {
