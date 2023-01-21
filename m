From: "traxys" <quentin+dev@familleboyer.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars: add lalrpop
Date: Sat, 21 Jan 2023 13:26:45 +0000
Message-ID: <211930.patch.19794d415f7a@nixpkgs.nixlore.dev>
In-Reply-To: <211930@nixpkgs.nixlore.dev>
References: <211930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211930/commits/19794d415f7a879ab847e3c4d949cdf66841f554
X-GitHub-Login: traxys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/grammars/default.nix    |  1 +
 .../tree-sitter/grammars/tree-sitter-lalrpop.json     | 11 +++++++++++
 pkgs/development/tools/parsing/tree-sitter/update.nix |  4 ++++
 3 files changed, 16 insertions(+)
 create mode 100644 pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-lalrpop.json

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
index de6ff5f66042..1684dcf068ae 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
@@ -48,6 +48,7 @@
   tree-sitter-jsonnet = lib.importJSON ./tree-sitter-jsonnet.json;
   tree-sitter-julia = lib.importJSON ./tree-sitter-julia.json;
   tree-sitter-kotlin = lib.importJSON ./tree-sitter-kotlin.json;
+  tree-sitter-lalrpop = lib.importJSON ./tree-sitter-lalrpop.json;
   tree-sitter-latex = lib.importJSON ./tree-sitter-latex.json;
   tree-sitter-ledger = lib.importJSON ./tree-sitter-ledger.json;
   tree-sitter-llvm = lib.importJSON ./tree-sitter-llvm.json;
diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-lalrpop.json b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-lalrpop.json
new file mode 100644
index 000000000000..150329659552
--- /dev/null
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-lalrpop.json
@@ -0,0 +1,11 @@
+{
+  "url": "https://github.com/traxys/tree-sitter-lalrpop",
+  "rev": "7744b56f03ac1e5643fad23c9dd90837fe97291e",
+  "date": "2022-02-14T10:03:17+01:00",
+  "path": "/nix/store/dh7ja188ab6hgrb0zmij5l57gl1vd9zj-tree-sitter-lalrpop",
+  "sha256": "1mgfcr03fjcg82dpzjkpm54a7im4llv15jbapg3r2vmzakb86gy7",
+  "fetchLFS": false,
+  "fetchSubmodules": false,
+  "deepClone": false,
+  "leaveDotGit": false
+}
diff --git a/pkgs/development/tools/parsing/tree-sitter/update.nix b/pkgs/development/tools/parsing/tree-sitter/update.nix
index 5283c7c6c3d9..8c3fe7fb6677 100644
--- a/pkgs/development/tools/parsing/tree-sitter/update.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/update.nix
@@ -358,6 +358,10 @@ let
       orga = "sourcegraph";
       repo = "tree-sitter-jsonnet";
     };
+    "tree-sitter-lalrpop" = {
+      orga = "traxys";
+      repo = "tree-sitter-lalrpop";
+    };
   };
 
   allGrammars =
