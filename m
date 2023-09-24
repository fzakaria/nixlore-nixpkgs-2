From: "Akira Komamura" <akira.komamura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars: Add mermaid
Date: Sun, 24 Sep 2023 03:30:26 +0000
Message-ID: <257010.patch.487df229ba8c@nixpkgs.nixlore.dev>
In-Reply-To: <257010@nixpkgs.nixlore.dev>
References: <257010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257010/commits/487df229ba8c172b8ba027624106bc26cc345a99
X-GitHub-Login: akirak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/grammars/default.nix   |  1 +
 .../tree-sitter/grammars/tree-sitter-mermaid.json    | 12 ++++++++++++
 .../development/tools/parsing/tree-sitter/update.nix |  4 ++++
 3 files changed, 17 insertions(+)
 create mode 100644 pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-mermaid.json

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
index 29b65870fe29..f7e478d090a4 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
@@ -55,6 +55,7 @@
   tree-sitter-lua = lib.importJSON ./tree-sitter-lua.json;
   tree-sitter-make = lib.importJSON ./tree-sitter-make.json;
   tree-sitter-markdown = lib.importJSON ./tree-sitter-markdown.json;
+  tree-sitter-mermaid = lib.importJSON ./tree-sitter-mermaid.json;
   tree-sitter-nickel = lib.importJSON ./tree-sitter-nickel.json;
   tree-sitter-nix = lib.importJSON ./tree-sitter-nix.json;
   tree-sitter-norg = lib.importJSON ./tree-sitter-norg.json;
diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-mermaid.json b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-mermaid.json
new file mode 100644
index 000000000000..eb0b1d0e0d61
--- /dev/null
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-mermaid.json
@@ -0,0 +1,12 @@
+{
+  "url": "https://github.com/monaqa/tree-sitter-mermaid",
+  "rev": "e26a5f8898a8174f02b4cc9a9050eb3ccfb799f3",
+  "date": "2023-07-05T23:23:36+09:00",
+  "path": "/nix/store/c1qs86rnnh57zkkly1h00g2x10q1zria-tree-sitter-mermaid",
+  "sha256": "1vqp74312f88b22x9fp073c4hy6a77rq8bn2jw7priz98gd74cm8",
+  "hash": "sha256-qDJy2kPpx3wPl8IuhPM5ynhI2DjgutSFWAg5EQY5F+8=",
+  "fetchLFS": false,
+  "fetchSubmodules": false,
+  "deepClone": false,
+  "leaveDotGit": false
+}
diff --git a/pkgs/development/tools/parsing/tree-sitter/update.nix b/pkgs/development/tools/parsing/tree-sitter/update.nix
index b2f301aee54a..6017a50b060f 100644
--- a/pkgs/development/tools/parsing/tree-sitter/update.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/update.nix
@@ -387,6 +387,10 @@ let
       orga = "szebniok";
       repo = "tree-sitter-wgsl";
     };
+    "tree-sitter-mermaid" = {
+      orga = "monaqa";
+      repo = "tree-sitter-mermaid";
+    };
   };
 
   allGrammars =
