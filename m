From: "Mark Sisson" <5761292+marksisson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter/update: add swift grammar
Date: Thu, 17 Nov 2022 21:25:07 +0000
Message-ID: <201680.patch.64186424fad0@nixpkgs.nixlore.dev>
In-Reply-To: <201680@nixpkgs.nixlore.dev>
References: <201680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201680/commits/64186424fad0270215c9a554b2be2e82bf09c5c1
X-GitHub-Login: marksisson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/grammars/default.nix    |  1 +
 .../tree-sitter/grammars/tree-sitter-swift.json       | 11 +++++++++++
 pkgs/development/tools/parsing/tree-sitter/update.nix |  4 ++++
 3 files changed, 16 insertions(+)
 create mode 100644 pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-swift.json

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
index de6ff5f66042..96d29fc7f7b0 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
@@ -84,6 +84,7 @@
   tree-sitter-supercollider = lib.importJSON ./tree-sitter-supercollider.json;
   tree-sitter-surface = lib.importJSON ./tree-sitter-surface.json;
   tree-sitter-svelte = lib.importJSON ./tree-sitter-svelte.json;
+  tree-sitter-swift = lib.importJSON ./tree-sitter-swift.json;
   tree-sitter-tiger = lib.importJSON ./tree-sitter-tiger.json;
   tree-sitter-tlaplus = lib.importJSON ./tree-sitter-tlaplus.json;
   tree-sitter-toml = lib.importJSON ./tree-sitter-toml.json;
diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-swift.json b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-swift.json
new file mode 100644
index 000000000000..f06409621d80
--- /dev/null
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-swift.json
@@ -0,0 +1,11 @@
+{
+  "url": "https://github.com/alex-pinkus/tree-sitter-swift",
+  "rev": "3cd052dee72128b1d92b8c4928390b75417c8e6f",
+  "date": "2022-10-08T16:25:26-07:00",
+  "path": "/nix/store/xqdbfhimqsfwiiqx2n1m5l59kbprfpyl-tree-sitter-swift",
+  "sha256": "19v732skp5h83g9w13pi750bmxyqsvsn0liv7vmwlqgx654vys19",
+  "fetchLFS": false,
+  "fetchSubmodules": false,
+  "deepClone": false,
+  "leaveDotGit": false
+}
diff --git a/pkgs/development/tools/parsing/tree-sitter/update.nix b/pkgs/development/tools/parsing/tree-sitter/update.nix
index 5283c7c6c3d9..beb650a7e14d 100644
--- a/pkgs/development/tools/parsing/tree-sitter/update.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/update.nix
@@ -358,6 +358,10 @@ let
       orga = "sourcegraph";
       repo = "tree-sitter-jsonnet";
     };
+    "tree-sitter-swift" = {
+      orga = "alex-pinkus";
+      repo = "tree-sitter-swift";
+    };
   };
 
   allGrammars =
