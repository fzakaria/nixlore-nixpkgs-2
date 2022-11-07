From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] tree-sitter/grammars: toml -> json and add schema
Date: Mon, 07 Nov 2022 14:16:12 +0000
Message-ID: <200028.patch.da6da251697a@nixpkgs.nixlore.dev>
In-Reply-To: <200028@nixpkgs.nixlore.dev>
References: <200028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200028/commits/da6da251697a2dd858e8539c23569e29944b8f61
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The toml quickly got out of hand when I wanted to add more fields to
the list of known grammars, since then you need something like

```
[[knownTreeSitterOrgGrammarRepos.foo]]
repo = "foo"
[[knownTreeSitterOrgGrammarRepos.foo.grammars]]
name = "foo-grammar-bar"
location = "bar"
```

Just to express

```
{ knownTreeSitterOrgGrammarRepos = [
  { foo = {
      repo = "foo"
      grammars = [
        { name = "foo-grammar-bar"
          location = "bar"
        }
      ]
    }
  }
]}
```

Which translates to a *very* verbose config file.

Instead, let’s convert to json. Of course that means no comments are
possible, but there is a good solution that every modern editor
supports: json schema.
This also gives auto-completion and documentation for free.
---
 .../tools/parsing/tree-sitter/grammars.json   | 492 ++++++++++++++++++
 .../parsing/tree-sitter/grammars.schema.json  | 108 ++++
 .../tools/parsing/tree-sitter/grammars.toml   | 375 -------------
 .../tools/parsing/tree-sitter/update.nix      |  10 +-
 4 files changed, 605 insertions(+), 380 deletions(-)
 create mode 100644 pkgs/development/tools/parsing/tree-sitter/grammars.json
 create mode 100644 pkgs/development/tools/parsing/tree-sitter/grammars.schema.json
 delete mode 100644 pkgs/development/tools/parsing/tree-sitter/grammars.toml

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars.json b/pkgs/development/tools/parsing/tree-sitter/grammars.json
new file mode 100644
index 000000000000..751b93770f07
--- /dev/null
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars.json
@@ -0,0 +1,492 @@
+{
+  "$schema": "./grammars.schema.json",
+  "ignoredTreeSitterOrgRepos": [
+    {
+      "repo": "tree-sitter",
+      "reason": "main implementation"
+    },
+    {
+      "repo": "tree-sitter-cli",
+      "reason": "cli implementation"
+    },
+    {
+      "repo": "haskell-tree-sitter",
+      "reason": "this is the haskell language bindings, tree-sitter-haskell is the grammar"
+    },
+    {
+      "repo": "ruby-tree-sitter.old",
+      "reason": "this is the ruby language bindings, tree-sitter-ruby is the grammar"
+    },
+    {
+      "repo": "rust-tree-sitter",
+      "reason": "this is the (unmaintained) rust language bindings, tree-sitter-rust is the grammar"
+    },
+    {
+      "repo": "node-tree-sitter",
+      "reason": "this is the nodejs language bindings, tree-sitter-javascript is the grammar"
+    },
+    {
+      "repo": "py-tree-sitter",
+      "reason": "this is the python language bindings, tree-sitter-python is the grammar"
+    },
+    {
+      "repo": "afl-tree-sitter",
+      "reason": "afl fuzzing for tree sitter"
+    },
+    {
+      "repo": "highlight-schema",
+      "reason": "archived"
+    },
+    {
+      "repo": "tree-sitter.github.io",
+      "reason": "website"
+    },
+    {
+      "repo": "tree-sitter-razor",
+      "reason": "not maintained"
+    },
+    {
+      "repo": "tree-sitter-graph",
+      "reason": "rust library for constructing arbitrary graph structures from source code"
+    },
+    {
+      "repo": "tree-sitter-swift",
+      "reason": "abandoned"
+    }
+  ],
+  "knownTreeSitterOrgGrammarRepos": [
+    {
+      "repo": "tree-sitter-javascript"
+    },
+    {
+      "repo": "tree-sitter-c"
+    },
+    {
+      "repo": "tree-sitter-json"
+    },
+    {
+      "repo": "tree-sitter-cpp"
+    },
+    {
+      "repo": "tree-sitter-ruby"
+    },
+    {
+      "repo": "tree-sitter-go"
+    },
+    {
+      "repo": "tree-sitter-c-sharp"
+    },
+    {
+      "repo": "tree-sitter-python"
+    },
+    {
+      "repo": "tree-sitter-typescript"
+    },
+    {
+      "repo": "tree-sitter-rust"
+    },
+    {
+      "repo": "tree-sitter-bash"
+    },
+    {
+      "repo": "tree-sitter-php"
+    },
+    {
+      "repo": "tree-sitter-java"
+    },
+    {
+      "repo": "tree-sitter-scala"
+    },
+    {
+      "repo": "tree-sitter-ocaml"
+    },
+    {
+      "repo": "tree-sitter-julia"
+    },
+    {
+      "repo": "tree-sitter-agda"
+    },
+    {
+      "repo": "tree-sitter-fluent"
+    },
+    {
+      "repo": "tree-sitter-html"
+    },
+    {
+      "repo": "tree-sitter-haskell"
+    },
+    {
+      "repo": "tree-sitter-regex"
+    },
+    {
+      "repo": "tree-sitter-css"
+    },
+    {
+      "repo": "tree-sitter-verilog"
+    },
+    {
+      "repo": "tree-sitter-jsdoc"
+    },
+    {
+      "repo": "tree-sitter-ql"
+    },
+    {
+      "repo": "tree-sitter-ql-dbscheme"
+    },
+    {
+      "repo": "tree-sitter-embedded-template"
+    },
+    {
+      "repo": "tree-sitter-tsq"
+    },
+    {
+      "repo": "tree-sitter-toml"
+    }
+  ],
+  "otherGrammars": {
+    "tree-sitter-beancount": {
+      "type": "github",
+      "orga": "polarmutex",
+      "repo": "tree-sitter-beancount"
+    },
+    "tree-sitter-clojure": {
+      "type": "github",
+      "orga": "sogaiu",
+      "repo": "tree-sitter-clojure"
+    },
+    "tree-sitter-comment": {
+      "type": "github",
+      "orga": "stsewd",
+      "repo": "tree-sitter-comment"
+    },
+    "tree-sitter-dart": {
+      "type": "github",
+      "orga": "usernobody14",
+      "repo": "tree-sitter-dart"
+    },
+    "tree-sitter-elisp": {
+      "type": "github",
+      "orga": "wilfred",
+      "repo": "tree-sitter-elisp"
+    },
+    "tree-sitter-nix": {
+      "type": "github",
+      "orga": "cstrahan",
+      "repo": "tree-sitter-nix"
+    },
+    "tree-sitter-latex": {
+      "type": "github",
+      "orga": "latex-lsp",
+      "repo": "tree-sitter-latex"
+    },
+    "tree-sitter-lua": {
+      "type": "github",
+      "orga": "MunifTanjim",
+      "repo": "tree-sitter-lua"
+    },
+    "tree-sitter-fennel": {
+      "type": "github",
+      "orga": "travonted",
+      "repo": "tree-sitter-fennel"
+    },
+    "tree-sitter-make": {
+      "type": "github",
+      "orga": "alemuller",
+      "repo": "tree-sitter-make"
+    },
+    "tree-sitter-markdown": {
+      "type": "github",
+      "orga": "MDeiml",
+      "repo": "tree-sitter-markdown"
+    },
+    "tree-sitter-rego": {
+      "type": "github",
+      "orga": "FallenAngel97",
+      "repo": "tree-sitter-rego"
+    },
+    "tree-sitter-rst": {
+      "type": "github",
+      "orga": "stsewd",
+      "repo": "tree-sitter-rst"
+    },
+    "tree-sitter-svelte": {
+      "type": "github",
+      "orga": "Himujjal",
+      "repo": "tree-sitter-svelte"
+    },
+    "tree-sitter-sql": {
+      "type": "github",
+      "orga": "m-novikov",
+      "repo": "tree-sitter-sql"
+    },
+    "tree-sitter-vim": {
+      "type": "github",
+      "orga": "vigoux",
+      "repo": "tree-sitter-viml"
+    },
+    "tree-sitter-yaml": {
+      "type": "github",
+      "orga": "ikatyang",
+      "repo": "tree-sitter-yaml"
+    },
+    "tree-sitter-zig": {
+      "type": "github",
+      "orga": "maxxnino",
+      "repo": "tree-sitter-zig"
+    },
+    "tree-sitter-fish": {
+      "type": "github",
+      "orga": "ram02z",
+      "repo": "tree-sitter-fish"
+    },
+    "tree-sitter-dot": {
+      "type": "github",
+      "orga": "rydesun",
+      "repo": "tree-sitter-dot"
+    },
+    "tree-sitter-norg": {
+      "type": "github",
+      "orga": "nvim-neorg",
+      "repo": "tree-sitter-norg"
+    },
+    "tree-sitter-commonlisp": {
+      "type": "github",
+      "orga": "thehamsta",
+      "repo": "tree-sitter-commonlisp"
+    },
+    "tree-sitter-cuda": {
+      "type": "github",
+      "orga": "thehamsta",
+      "repo": "tree-sitter-cuda"
+    },
+    "tree-sitter-glsl": {
+      "type": "github",
+      "orga": "thehamsta",
+      "repo": "tree-sitter-glsl"
+    },
+    "tree-sitter-dockerfile": {
+      "type": "github",
+      "orga": "camdencheek",
+      "repo": "tree-sitter-dockerfile"
+    },
+    "tree-sitter-ledger": {
+      "type": "github",
+      "orga": "cbarrete",
+      "repo": "tree-sitter-ledger"
+    },
+    "tree-sitter-gomod": {
+      "type": "github",
+      "orga": "camdencheek",
+      "repo": "tree-sitter-go-mod"
+    },
+    "tree-sitter-gowork": {
+      "type": "github",
+      "orga": "omertuc",
+      "repo": "tree-sitter-go-work"
+    },
+    "tree-sitter-graphql": {
+      "type": "github",
+      "orga": "bkegley",
+      "repo": "tree-sitter-graphql"
+    },
+    "tree-sitter-pgn": {
+      "type": "github",
+      "orga": "rolandwalker",
+      "repo": "tree-sitter-pgn"
+    },
+    "tree-sitter-perl": {
+      "type": "github",
+      "orga": "ganezdragon",
+      "repo": "tree-sitter-perl"
+    },
+    "tree-sitter-kotlin": {
+      "type": "github",
+      "orga": "fwcd",
+      "repo": "tree-sitter-kotlin"
+    },
+    "tree-sitter-scss": {
+      "type": "github",
+      "orga": "serenadeai",
+      "repo": "tree-sitter-scss"
+    },
+    "tree-sitter-erlang": {
+      "type": "github",
+      "orga": "abstractmachineslab",
+      "repo": "tree-sitter-erlang"
+    },
+    "tree-sitter-elixir": {
+      "type": "github",
+      "orga": "elixir-lang",
+      "repo": "tree-sitter-elixir"
+    },
+    "tree-sitter-surface": {
+      "type": "github",
+      "orga": "connorlay",
+      "repo": "tree-sitter-surface"
+    },
+    "tree-sitter-heex": {
+      "type": "github",
+      "orga": "connorlay",
+      "repo": "tree-sitter-heex"
+    },
+    "tree-sitter-supercollider": {
+      "type": "github",
+      "orga": "madskjeldgaard",
+      "repo": "tree-sitter-supercollider"
+    },
+    "tree-sitter-tlaplus": {
+      "type": "github",
+      "orga": "tlaplus-community",
+      "repo": "tree-sitter-tlaplus"
+    },
+    "tree-sitter-glimmer": {
+      "type": "github",
+      "orga": "alexlafroscia",
+      "repo": "tree-sitter-glimmer"
+    },
+    "tree-sitter-pug": {
+      "type": "github",
+      "orga": "zealot128",
+      "repo": "tree-sitter-pug"
+    },
+    "tree-sitter-vue": {
+      "type": "github",
+      "orga": "ikatyang",
+      "repo": "tree-sitter-vue"
+    },
+    "tree-sitter-elm": {
+      "type": "github",
+      "orga": "elm-tooling",
+      "repo": "tree-sitter-elm"
+    },
+    "tree-sitter-yang": {
+      "type": "github",
+      "orga": "hubro",
+      "repo": "tree-sitter-yang"
+    },
+    "tree-sitter-query": {
+      "type": "github",
+      "orga": "nvim-treesitter",
+      "repo": "tree-sitter-query"
+    },
+    "tree-sitter-sparql": {
+      "type": "github",
+      "orga": "bonabeavis",
+      "repo": "tree-sitter-sparql"
+    },
+    "tree-sitter-gdscript": {
+      "type": "github",
+      "orga": "prestonknopp",
+      "repo": "tree-sitter-gdscript"
+    },
+    "tree-sitter-godot-resource": {
+      "type": "github",
+      "orga": "prestonknopp",
+      "repo": "tree-sitter-godot-resource"
+    },
+    "tree-sitter-turtle": {
+      "type": "github",
+      "orga": "bonabeavis",
+      "repo": "tree-sitter-turtle"
+    },
+    "tree-sitter-devicetree": {
+      "type": "github",
+      "orga": "joelspadin",
+      "repo": "tree-sitter-devicetree"
+    },
+    "tree-sitter-r": {
+      "type": "github",
+      "orga": "r-lib",
+      "repo": "tree-sitter-r"
+    },
+    "tree-sitter-bibtex": {
+      "type": "github",
+      "orga": "latex-lsp",
+      "repo": "tree-sitter-bibtex"
+    },
+    "tree-sitter-fortran": {
+      "type": "github",
+      "orga": "stadelmanma",
+      "repo": "tree-sitter-fortran"
+    },
+    "tree-sitter-cmake": {
+      "type": "github",
+      "orga": "uyha",
+      "repo": "tree-sitter-cmake"
+    },
+    "tree-sitter-janet-simple": {
+      "type": "github",
+      "orga": "sogaiu",
+      "repo": "tree-sitter-janet-simple"
+    },
+    "tree-sitter-json5": {
+      "type": "github",
+      "orga": "joakker",
+      "repo": "tree-sitter-json5"
+    },
+    "tree-sitter-pioasm": {
+      "type": "github",
+      "orga": "leo60228",
+      "repo": "tree-sitter-pioasm"
+    },
+    "tree-sitter-hjson": {
+      "type": "github",
+      "orga": "winston0410",
+      "repo": "tree-sitter-hjson"
+    },
+    "tree-sitter-llvm": {
+      "type": "github",
+      "orga": "benwilliamgraham",
+      "repo": "tree-sitter-llvm"
+    },
+    "tree-sitter-http": {
+      "type": "github",
+      "orga": "ntbbloodbath",
+      "repo": "tree-sitter-http"
+    },
+    "tree-sitter-prisma": {
+      "type": "github",
+      "orga": "victorhqc",
+      "repo": "tree-sitter-prisma"
+    },
+    "tree-sitter-org-nvim": {
+      "type": "github",
+      "orga": "milisims",
+      "repo": "tree-sitter-org"
+    },
+    "tree-sitter-hcl": {
+      "type": "github",
+      "orga": "MichaHoffmann",
+      "repo": "tree-sitter-hcl"
+    },
+    "tree-sitter-scheme": {
+      "type": "github",
+      "orga": "6cdh",
+      "repo": "tree-sitter-scheme"
+    },
+    "tree-sitter-tiger": {
+      "type": "github",
+      "orga": "ambroisie",
+      "repo": "tree-sitter-tiger"
+    },
+    "tree-sitter-nickel": {
+      "type": "github",
+      "orga": "nickel-lang",
+      "repo": "tree-sitter-nickel"
+    },
+    "tree-sitter-smithy": {
+      "type": "github",
+      "orga": "indoorvivants",
+      "repo": "tree-sitter-smithy"
+    },
+    "tree-sitter-jsonnet": {
+      "type": "github",
+      "orga": "sourcegraph",
+      "repo": "tree-sitter-jsonnet"
+    },
+    "tree-sitter-jsonc": {
+      "type": "gitlab",
+      "projectId": "24426815"
+    }
+  }
+}
diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars.schema.json b/pkgs/development/tools/parsing/tree-sitter/grammars.schema.json
new file mode 100644
index 000000000000..5269c1b1c990
--- /dev/null
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars.schema.json
@@ -0,0 +1,108 @@
+{
+  "$schema": "http://json-schema.org/draft-07/schema",
+  "description": "Definition of all tree-sitter grammars we know of.\n\nUsed by both the update script and the default.nix to construct the list of grammars.\n\nGrammar list: https://github.com/tree-sitter/tree-sitter/blob/master/docs/index.md\n",
+  "type": "object",
+  "required": [
+    "ignoredTreeSitterOrgRepos"
+  ],
+  "properties": {
+    "ignoredTreeSitterOrgRepos": {
+      "description": "Repositories in the tree-sitter github org that we want to ignore.\nThese do not contain grammars.\n\nWe want to have a full overview of the tree-sitter organization, so that we can notice when a new grammar is added.\n",
+      "type": "array",
+      "items": {
+        "type": "object",
+        "required": [
+          "repo",
+          "reason"
+        ],
+        "properties": {
+          "repo": {
+            "description": "Repository in the tree-sitter github organization which should be ignored.",
+            "type": "string"
+          },
+          "reason": {
+            "description": "Reason why this repository is ignored.",
+            "type": "string"
+          }
+        }
+      }
+    },
+    "knownTreeSitterOrgGrammarRepos": {
+      "description": "Grammars we want to fetch from the tree-sitter github orga",
+      "type": "array",
+      "items": {
+        "type": "object",
+        "required": [
+          "repo"
+        ],
+        "properties": {
+          "repo": {
+            "description": "Repository name in the tree-sitter github organizaiton, containing a grammar. If there is no `grammars` field, this name will also be used as the name of the grammar & the nix attribute.",
+            "type": "string"
+          }
+        }
+      }
+    },
+    "otherGrammars": {
+      "description": "Additional grammars that are not in the official github orga.\nIf you need a grammar that already exists in the official orga, make sure to give it a different name.\n",
+      "type": "object",
+      "additionalProperties": {
+        "allOf": [
+          {
+            "description": "A grammar that does not live in the official tree-sitter github orga.",
+            "type": "object",
+            "required": [
+              "type"
+            ],
+            "properties": {
+              "type": {
+                "description": "The type of repo to fetch.",
+                "enum": [
+                  "github",
+                  "gitlab"
+                ]
+              }
+            }
+          },
+          {
+            "oneOf": [
+              {
+                "required": [
+                  "orga",
+                  "repo"
+                ],
+                "properties": {
+                  "type": {
+                    "const": "github"
+                  },
+                  "orga": {
+                    "description": "The github organization of this grammar’s repo",
+                    "type": "string"
+                  },
+                  "repo": {
+                    "description": "The github repo",
+                    "type": "string"
+                  }
+                }
+              },
+              {
+                "required": [
+                  "projectId"
+                ],
+                "properties": {
+                  "type": {
+                    "const": "gitlab"
+                  },
+                  "projectId": {
+                    "description": "The Gitlab projectId of this repository. It is displayed below the repository name on the web UI.",
+                    "type": "string"
+                  }
+                }
+              }
+            ]
+          }
+        ]
+      }
+    }
+  }
+}
diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars.toml b/pkgs/development/tools/parsing/tree-sitter/grammars.toml
deleted file mode 100644
index 488cf5b81035..000000000000
--- a/pkgs/development/tools/parsing/tree-sitter/grammars.toml
+++ /dev/null
@@ -1,375 +0,0 @@
-# Grammar list:
-# https://github.com/tree-sitter/tree-sitter/blob/master/docs/index.md
-
-# repos of the tree-sitter github orga we want to ignore (not grammars)
-ignoredTreeSitterOrgRepos = [
-  "tree-sitter",
-  "tree-sitter-cli",
-  # this is the haskell language bindings, tree-sitter-haskell is the grammar
-  "haskell-tree-sitter",
-  # this is the ruby language bindings, tree-sitter-ruby is the grammar
-  "ruby-tree-sitter.old",
-  # this is the (unmaintained) rust language bindings, tree-sitter-rust is the grammar
-  "rust-tree-sitter",
-  # this is the nodejs language bindings, tree-sitter-javascript is the grammar
-  "node-tree-sitter",
-  # this is the python language bindings, tree-sitter-python is the grammar
-  "py-tree-sitter",
-  # afl fuzzing for tree sitter
-  "afl-tree-sitter",
-  # archived
-  "highlight-schema",
-  # website
-  "tree-sitter.github.io",
-  # not maintained
-  "tree-sitter-razor",
-  # rust library for constructing arbitrary graph structures from source code
-  "tree-sitter-graph",
-  # abandoned
-  "tree-sitter-swift",
-]
-
-# Grammars we want to fetch from the tree-sitter github orga
-[[knownTreeSitterOrgGrammarRepos]]
-repo = "tree-sitter-javascript"
-[[knownTreeSitterOrgGrammarRepos]]
-repo = "tree-sitter-c"
-[[knownTreeSitterOrgGrammarRepos]]
-repo = "tree-sitter-json"
-[[knownTreeSitterOrgGrammarRepos]]
-repo = "tree-sitter-cpp"
-[[knownTreeSitterOrgGrammarRepos]]
-repo = "tree-sitter-ruby"
-[[knownTreeSitterOrgGrammarRepos]]
-repo = "tree-sitter-go"
-[[knownTreeSitterOrgGrammarRepos]]
-repo = "tree-sitter-c-sharp"
-[[knownTreeSitterOrgGrammarRepos]]
-repo = "tree-sitter-python"
-[[knownTreeSitterOrgGrammarRepos]]
-repo = "tree-sitter-typescript"
-[[knownTreeSitterOrgGrammarRepos]]
-repo = "tree-sitter-rust"
-[[knownTreeSitterOrgGrammarRepos]]
-repo = "tree-sitter-bash"
-[[knownTreeSitterOrgGrammarRepos]]
-repo = "tree-sitter-php"
-[[knownTreeSitterOrgGrammarRepos]]
-repo = "tree-sitter-java"
-[[knownTreeSitterOrgGrammarRepos]]
-repo = "tree-sitter-scala"
-[[knownTreeSitterOrgGrammarRepos]]
-repo = "tree-sitter-ocaml"
-[[knownTreeSitterOrgGrammarRepos]]
-repo = "tree-sitter-julia"
-[[knownTreeSitterOrgGrammarRepos]]
-repo = "tree-sitter-agda"
-[[knownTreeSitterOrgGrammarRepos]]
-repo = "tree-sitter-fluent"
-[[knownTreeSitterOrgGrammarRepos]]
-repo = "tree-sitter-html"
-[[knownTreeSitterOrgGrammarRepos]]
-repo = "tree-sitter-haskell"
-[[knownTreeSitterOrgGrammarRepos]]
-repo = "tree-sitter-regex"
-[[knownTreeSitterOrgGrammarRepos]]
-repo = "tree-sitter-css"
-[[knownTreeSitterOrgGrammarRepos]]
-repo = "tree-sitter-verilog"
-[[knownTreeSitterOrgGrammarRepos]]
-repo = "tree-sitter-jsdoc"
-[[knownTreeSitterOrgGrammarRepos]]
-repo = "tree-sitter-ql"
-[[knownTreeSitterOrgGrammarRepos]]
-repo = "tree-sitter-ql-dbscheme"
-[[knownTreeSitterOrgGrammarRepos]]
-repo = "tree-sitter-embedded-template"
-[[knownTreeSitterOrgGrammarRepos]]
-repo = "tree-sitter-tsq"
-[[knownTreeSitterOrgGrammarRepos]]
-repo = "tree-sitter-toml"
-
-
-# Additional grammars that are not in the official github orga.
-# If you need a grammar that already exists in the official orga,
-# make sure to give it a different name.
-#
-# This can be type == "github", then it needs an orga and a repo.
-#
-# Or it can be type == "gitlab", then it needs a projectId,
-# which you can find under the repository name on gitlab.
-[otherGrammars.tree-sitter-beancount]
-type = "github"
-orga = "polarmutex"
-repo = "tree-sitter-beancount"
-[otherGrammars.tree-sitter-clojure]
-type = "github"
-orga = "sogaiu"
-repo = "tree-sitter-clojure"
-[otherGrammars.tree-sitter-comment]
-type = "github"
-orga = "stsewd"
-repo = "tree-sitter-comment"
-[otherGrammars.tree-sitter-dart]
-type = "github"
-orga = "usernobody14"
-repo = "tree-sitter-dart"
-[otherGrammars.tree-sitter-elisp]
-type = "github"
-orga = "wilfred"
-repo = "tree-sitter-elisp"
-[otherGrammars.tree-sitter-nix]
-type = "github"
-orga = "cstrahan"
-repo = "tree-sitter-nix"
-[otherGrammars.tree-sitter-latex]
-type = "github"
-orga = "latex-lsp"
-repo = "tree-sitter-latex"
-[otherGrammars.tree-sitter-lua]
-type = "github"
-orga = "MunifTanjim"
-repo = "tree-sitter-lua"
-[otherGrammars.tree-sitter-fennel]
-type = "github"
-orga = "travonted"
-repo = "tree-sitter-fennel"
-[otherGrammars.tree-sitter-make]
-type = "github"
-orga = "alemuller"
-repo = "tree-sitter-make"
-[otherGrammars.tree-sitter-markdown]
-type = "github"
-orga = "MDeiml"
-repo = "tree-sitter-markdown"
-[otherGrammars.tree-sitter-rego]
-type = "github"
-orga = "FallenAngel97"
-repo = "tree-sitter-rego"
-[otherGrammars.tree-sitter-rst]
-type = "github"
-orga = "stsewd"
-repo = "tree-sitter-rst"
-[otherGrammars.tree-sitter-svelte]
-type = "github"
-orga = "Himujjal"
-repo = "tree-sitter-svelte"
-[otherGrammars.tree-sitter-sql]
-type = "github"
-orga = "m-novikov"
-repo = "tree-sitter-sql"
-[otherGrammars.tree-sitter-vim]
-type = "github"
-orga = "vigoux"
-repo = "tree-sitter-viml"
-[otherGrammars.tree-sitter-yaml]
-type = "github"
-orga = "ikatyang"
-repo = "tree-sitter-yaml"
-[otherGrammars.tree-sitter-zig]
-type = "github"
-orga = "maxxnino"
-repo = "tree-sitter-zig"
-[otherGrammars.tree-sitter-fish]
-type = "github"
-orga = "ram02z"
-repo = "tree-sitter-fish"
-[otherGrammars.tree-sitter-dot]
-type = "github"
-orga = "rydesun"
-repo = "tree-sitter-dot"
-[otherGrammars.tree-sitter-norg]
-type = "github"
-orga = "nvim-neorg"
-repo = "tree-sitter-norg"
-[otherGrammars.tree-sitter-commonlisp]
-type = "github"
-orga = "thehamsta"
-repo = "tree-sitter-commonlisp"
-[otherGrammars.tree-sitter-cuda]
-type = "github"
-orga = "thehamsta"
-repo = "tree-sitter-cuda"
-[otherGrammars.tree-sitter-glsl]
-type = "github"
-orga = "thehamsta"
-repo = "tree-sitter-glsl"
-[otherGrammars.tree-sitter-dockerfile]
-type = "github"
-orga = "camdencheek"
-repo = "tree-sitter-dockerfile"
-[otherGrammars.tree-sitter-ledger]
-type = "github"
-orga = "cbarrete"
-repo = "tree-sitter-ledger"
-[otherGrammars.tree-sitter-gomod]
-type = "github"
-orga = "camdencheek"
-repo = "tree-sitter-go-mod"
-[otherGrammars.tree-sitter-gowork]
-type = "github"
-orga = "omertuc"
-repo = "tree-sitter-go-work"
-[otherGrammars.tree-sitter-graphql]
-type = "github"
-orga = "bkegley"
-repo = "tree-sitter-graphql"
-[otherGrammars.tree-sitter-pgn]
-type = "github"
-orga = "rolandwalker"
-repo = "tree-sitter-pgn"
-[otherGrammars.tree-sitter-perl]
-type = "github"
-orga = "ganezdragon"
-repo = "tree-sitter-perl"
-[otherGrammars.tree-sitter-kotlin]
-type = "github"
-orga = "fwcd"
-repo = "tree-sitter-kotlin"
-[otherGrammars.tree-sitter-scss]
-type = "github"
-orga = "serenadeai"
-repo = "tree-sitter-scss"
-[otherGrammars.tree-sitter-erlang]
-type = "github"
-orga = "abstractmachineslab"
-repo = "tree-sitter-erlang"
-[otherGrammars.tree-sitter-elixir]
-type = "github"
-orga = "elixir-lang"
-repo = "tree-sitter-elixir"
-[otherGrammars.tree-sitter-surface]
-type = "github"
-orga = "connorlay"
-repo = "tree-sitter-surface"
-[otherGrammars.tree-sitter-heex]
-type = "github"
-orga = "connorlay"
-repo = "tree-sitter-heex"
-[otherGrammars.tree-sitter-supercollider]
-type = "github"
-orga = "madskjeldgaard"
-repo = "tree-sitter-supercollider"
-[otherGrammars.tree-sitter-tlaplus]
-type = "github"
-orga = "tlaplus-community"
-repo = "tree-sitter-tlaplus"
-[otherGrammars.tree-sitter-glimmer]
-type = "github"
-orga = "alexlafroscia"
-repo = "tree-sitter-glimmer"
-[otherGrammars.tree-sitter-pug]
-type = "github"
-orga = "zealot128"
-repo = "tree-sitter-pug"
-[otherGrammars.tree-sitter-vue]
-type = "github"
-orga = "ikatyang"
-repo = "tree-sitter-vue"
-[otherGrammars.tree-sitter-elm]
-type = "github"
-orga = "elm-tooling"
-repo = "tree-sitter-elm"
-[otherGrammars.tree-sitter-yang]
-type = "github"
-orga = "hubro"
-repo = "tree-sitter-yang"
-[otherGrammars.tree-sitter-query]
-type = "github"
-orga = "nvim-treesitter"
-repo = "tree-sitter-query"
-[otherGrammars.tree-sitter-sparql]
-type = "github"
-orga = "bonabeavis"
-repo = "tree-sitter-sparql"
-[otherGrammars.tree-sitter-gdscript]
-type = "github"
-orga = "prestonknopp"
-repo = "tree-sitter-gdscript"
-[otherGrammars.tree-sitter-godot-resource]
-type = "github"
-orga = "prestonknopp"
-repo = "tree-sitter-godot-resource"
-[otherGrammars.tree-sitter-turtle]
-type = "github"
-orga = "bonabeavis"
-repo = "tree-sitter-turtle"
-[otherGrammars.tree-sitter-devicetree]
-type = "github"
-orga = "joelspadin"
-repo = "tree-sitter-devicetree"
-[otherGrammars.tree-sitter-r]
-type = "github"
-orga = "r-lib"
-repo = "tree-sitter-r"
-[otherGrammars.tree-sitter-bibtex]
-type = "github"
-orga = "latex-lsp"
-repo = "tree-sitter-bibtex"
-[otherGrammars.tree-sitter-fortran]
-type = "github"
-orga = "stadelmanma"
-repo = "tree-sitter-fortran"
-[otherGrammars.tree-sitter-cmake]
-type = "github"
-orga = "uyha"
-repo = "tree-sitter-cmake"
-[otherGrammars.tree-sitter-janet-simple]
-type = "github"
-orga = "sogaiu"
-repo = "tree-sitter-janet-simple"
-[otherGrammars.tree-sitter-json5]
-type = "github"
-orga = "joakker"
-repo = "tree-sitter-json5"
-[otherGrammars.tree-sitter-pioasm]
-type = "github"
-orga = "leo60228"
-repo = "tree-sitter-pioasm"
-[otherGrammars.tree-sitter-hjson]
-type = "github"
-orga = "winston0410"
-repo = "tree-sitter-hjson"
-[otherGrammars.tree-sitter-llvm]
-type = "github"
-orga = "benwilliamgraham"
-repo = "tree-sitter-llvm"
-[otherGrammars.tree-sitter-http]
-type = "github"
-orga = "ntbbloodbath"
-repo = "tree-sitter-http"
-[otherGrammars.tree-sitter-prisma]
-type = "github"
-orga = "victorhqc"
-repo = "tree-sitter-prisma"
-[otherGrammars.tree-sitter-org-nvim]
-type = "github"
-orga = "milisims"
-repo = "tree-sitter-org"
-[otherGrammars.tree-sitter-hcl]
-type = "github"
-orga = "MichaHoffmann"
-repo = "tree-sitter-hcl"
-[otherGrammars.tree-sitter-scheme]
-type = "github"
-orga = "6cdh"
-repo = "tree-sitter-scheme"
-[otherGrammars.tree-sitter-tiger]
-type = "github"
-orga = "ambroisie"
-repo = "tree-sitter-tiger"
-[otherGrammars.tree-sitter-nickel]
-type = "github"
-orga = "nickel-lang"
-repo = "tree-sitter-nickel"
-[otherGrammars.tree-sitter-smithy]
-type = "github"
-orga = "indoorvivants"
-repo = "tree-sitter-smithy"
-[otherGrammars.tree-sitter-jsonnet]
-type = "github"
-orga = "sourcegraph"
-repo = "tree-sitter-jsonnet"
-[otherGrammars.tree-sitter-jsonc]
-type = "gitlab"
-projectId = "24426815"
diff --git a/pkgs/development/tools/parsing/tree-sitter/update.nix b/pkgs/development/tools/parsing/tree-sitter/update.nix
index 0ccc9cf80beb..f27b9aabe9d1 100644
--- a/pkgs/development/tools/parsing/tree-sitter/update.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/update.nix
@@ -11,7 +11,7 @@
 
 
 let
-  grammarsToml = builtins.fromTOML (builtins.readFile ./grammars.toml);
+  grammarsJson = lib.importJSON ./grammars.json;
 
 
   # a list of {nixRepoAttrName, type, <type-specific>}
@@ -29,11 +29,11 @@ let
                 inherit repo;
               };
             })
-          grammarsToml.knownTreeSitterOrgGrammarRepos);
+          grammarsJson.knownTreeSitterOrgGrammarRepos);
 
       merged =
         mergeAttrsUnique
-          grammarsToml.otherGrammars
+          grammarsJson.otherGrammars
           treeSitterOrgaGrammars;
     in
       lib.mapAttrsToList
@@ -64,13 +64,13 @@ let
         nix-prefetch-git = "${nix-prefetch-git}/bin/nix-prefetch-git";
         printf = "${coreutils}/bin/printf";
       };
-      inherit (grammarsToml)
+      inherit (grammarsJson)
         ignoredTreeSitterOrgRepos
         ;
       knownTreeSitterOrgGrammarRepos =
         map
           ({repo, ...}: repo)
-          grammarsToml.knownTreeSitterOrgGrammarRepos;
+          grammarsJson.knownTreeSitterOrgGrammarRepos;
     }
     (writers.writePython3 "updateImpl" {
         flakeIgnore = ["E501"];
