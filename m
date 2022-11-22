From: "Avraham Appel" <aappel248@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treesitter: add phpdoc to grammars
Date: Tue, 22 Nov 2022 03:04:07 +0000
Message-ID: <202284.patch.d3eceb535e2c@nixpkgs.nixlore.dev>
In-Reply-To: <202284@nixpkgs.nixlore.dev>
References: <202284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202284/commits/d3eceb535e2cfdc8c3cfa9d6b977da9675c740a1
X-GitHub-Login: avrahamappel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding this to the main list of treesitter grammars, as nvim-treesitter
already includes it.

A couple other grammars were also added/updated.
---
 .../tools/parsing/tree-sitter/grammars/default.nix    |  1 +
 .../tree-sitter/grammars/tree-sitter-agda.json        | 11 +++++++++++
 .../tree-sitter/grammars/tree-sitter-fluent.json      | 11 +++++++++++
 .../tree-sitter/grammars/tree-sitter-haskell.json     |  8 ++++----
 .../tree-sitter/grammars/tree-sitter-norg.json        |  8 ++++----
 .../tree-sitter/grammars/tree-sitter-phpdoc.json      | 11 +++++++++++
 .../parsing/tree-sitter/grammars/tree-sitter-vim.json |  8 ++++----
 .../tree-sitter/grammars/tree-sitter-yang.json        |  8 ++++----
 pkgs/development/tools/parsing/tree-sitter/update.nix |  4 ++++
 9 files changed, 54 insertions(+), 16 deletions(-)
 create mode 100644 pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-agda.json
 create mode 100644 pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-fluent.json
 create mode 100644 pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-phpdoc.json

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
index de6ff5f66042..e6c5d649e555 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
@@ -62,6 +62,7 @@
   tree-sitter-perl = lib.importJSON ./tree-sitter-perl.json;
   tree-sitter-pgn = lib.importJSON ./tree-sitter-pgn.json;
   tree-sitter-php = lib.importJSON ./tree-sitter-php.json;
+  tree-sitter-phpdoc = lib.importJSON ./tree-sitter-phpdoc.json;
   tree-sitter-pioasm = lib.importJSON ./tree-sitter-pioasm.json;
   tree-sitter-prisma = lib.importJSON ./tree-sitter-prisma.json;
   tree-sitter-pug = lib.importJSON ./tree-sitter-pug.json;
diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-agda.json b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-agda.json
new file mode 100644
index 000000000000..36dd834d4d0f
--- /dev/null
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-agda.json
@@ -0,0 +1,11 @@
+{
+  "url": "https://github.com/tree-sitter/tree-sitter-agda",
+  "rev": "d710ff14d15ddee3764fd73a0837c6c4c8c913e9",
+  "date": "2019-09-20T18:06:06+08:00",
+  "path": "/nix/store/wqz9v9znaiwhhqi19hgig9bn0yvl4i9s-tree-sitter-agda",
+  "sha256": "1wpfj47l97pxk3i9rzdylqipy849r482fnj3lmx8byhalv7z1vm6",
+  "fetchLFS": false,
+  "fetchSubmodules": false,
+  "deepClone": false,
+  "leaveDotGit": false
+}
diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-fluent.json b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-fluent.json
new file mode 100644
index 000000000000..6eeb5ccfe0a5
--- /dev/null
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-fluent.json
@@ -0,0 +1,11 @@
+{
+  "url": "https://github.com/tree-sitter/tree-sitter-fluent",
+  "rev": "858fdd6f1e81992e00d3541bfb31bac9365d7a47",
+  "date": "2018-06-18T13:00:38-07:00",
+  "path": "/nix/store/zbj8abdlrqi9swm8qn8rhpqmjwcz145f-tree-sitter-fluent",
+  "sha256": "0528v9w0cs73p9048xrddb1wpdhr92sn1sw8yyqfrq5sq0danr9k",
+  "fetchLFS": false,
+  "fetchSubmodules": false,
+  "deepClone": false,
+  "leaveDotGit": false
+}
diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-haskell.json b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-haskell.json
index 13b55d76dd52..c6399080d7a1 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-haskell.json
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-haskell.json
@@ -1,9 +1,9 @@
 {
   "url": "https://github.com/tree-sitter/tree-sitter-haskell",
-  "rev": "bee6b49543e34c2967c6294a4b05e8bd2bf2da59",
-  "date": "2022-09-30T18:11:21+02:00",
-  "path": "/nix/store/d6c30iv724f2kpcb969zskcxbh6fcrdz-tree-sitter-haskell",
-  "sha256": "069pyll6nvzakj5rhpd28md9dfzhcap2jwffqkwjyaavwcwar9gz",
+  "rev": "aee3725d02cf3bca5f307b35dd3a96a97e109b4e",
+  "date": "2022-11-19T03:13:19+01:00",
+  "path": "/nix/store/40szsli32ssyyxf78xy23yvan24b6df7-tree-sitter-haskell",
+  "sha256": "19yvvny7z18bxjwx3ajbz66vh5gv9ds0h2gbz134i0vp3d3fnshf",
   "fetchLFS": false,
   "fetchSubmodules": false,
   "deepClone": false,
diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-norg.json b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-norg.json
index 5caac6cbe148..73ba00d9eda9 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-norg.json
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-norg.json
@@ -1,9 +1,9 @@
 {
   "url": "https://github.com/nvim-neorg/tree-sitter-norg",
-  "rev": "dfac5ad2740a79b18ae849590a924e7bad3f1b23",
-  "date": "2022-10-13T09:07:45+02:00",
-  "path": "/nix/store/9csv2xax6ris1wghj83gdf1sjvbh7jfq-tree-sitter-norg",
-  "sha256": "0jws376b7a2jqr0d32c20qh9v3d0wi8af95dprmfhi8pcvd5hzww",
+  "rev": "8ad20059c6f128861c4506fff866150ffee1d6f4",
+  "date": "2022-11-19T15:32:13+01:00",
+  "path": "/nix/store/h0wxvl5j5bwkad6bb7c55a9i82759cbi-tree-sitter-norg",
+  "sha256": "1wh2s8zrpyq3zi8i554jdpb4c2gs9kfnf3g2jmcrhvg79zg8ghnm",
   "fetchLFS": false,
   "fetchSubmodules": false,
   "deepClone": false,
diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-phpdoc.json b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-phpdoc.json
new file mode 100644
index 000000000000..5bc77780c7c5
--- /dev/null
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-phpdoc.json
@@ -0,0 +1,11 @@
+{
+  "url": "https://github.com/claytonrcarter/tree-sitter-phpdoc",
+  "rev": "2f4d16c861b5a454b577d057f247f9902d7b47f5",
+  "date": "2022-10-15T08:08:45-04:00",
+  "path": "/nix/store/1bi89iv0vsl122fk558vnw4lhsyhsq34-tree-sitter-phpdoc",
+  "sha256": "1ah4gqb2kz0d5qwvyqjc9zwbjs8p5qka0laj9yfzfdhna03y52pf",
+  "fetchLFS": false,
+  "fetchSubmodules": false,
+  "deepClone": false,
+  "leaveDotGit": false
+}
diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-vim.json b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-vim.json
index b019f2b79b13..451459f9e74c 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-vim.json
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-vim.json
@@ -1,9 +1,9 @@
 {
   "url": "https://github.com/vigoux/tree-sitter-viml",
-  "rev": "4ae7bd67706d7e10afed827ce2ded884ab41650f",
-  "date": "2022-11-02T08:03:51+01:00",
-  "path": "/nix/store/k2fsslkwfsxscmcghiz6qqah9v275hy9-tree-sitter-viml",
-  "sha256": "082yw8qgi4fp9wfjfinnyh60f6rvp7fbyi88yaw6kdx4mjrnl0z6",
+  "rev": "55ff1b080c09edeced9b748cf4c16d0b49d17fb9",
+  "date": "2022-11-21T10:29:58+01:00",
+  "path": "/nix/store/dbsgb2p0yvpqaj7a114ndqdzm4mslp9i-tree-sitter-viml",
+  "sha256": "080vimv12rrvfc9qkfzs8bsa1asdrab9mgy4j16kmyzlyd27mj3c",
   "fetchLFS": false,
   "fetchSubmodules": false,
   "deepClone": false,
diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-yang.json b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-yang.json
index 73d187230271..2eaa5f7f51b1 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-yang.json
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-yang.json
@@ -1,9 +1,9 @@
 {
   "url": "https://github.com/hubro/tree-sitter-yang",
-  "rev": "8e9d175982afcefa3dac8ca20d40d1643accd2bd",
-  "date": "2021-07-29T23:07:25+02:00",
-  "path": "/nix/store/ark7nssjv3jzy1kw9anlma7li5k9zpnb-tree-sitter-yang",
-  "sha256": "044q9fikaxnrcrnfwc7cfjnwdg6v7jb6rg7mj556iryv0bkv48s1",
+  "rev": "2c0e6be8dd4dcb961c345fa35c309ad4f5bd3502",
+  "date": "2022-11-21T21:25:21+01:00",
+  "path": "/nix/store/ypd2cggg44l0sx0snvkgjbspkfcyscmf-tree-sitter-yang",
+  "sha256": "1vwcsp20dhccr2ag5s09j3jz9cnlkndb2hdn0h3va7md8ka0lhp8",
   "fetchLFS": false,
   "fetchSubmodules": false,
   "deepClone": false,
diff --git a/pkgs/development/tools/parsing/tree-sitter/update.nix b/pkgs/development/tools/parsing/tree-sitter/update.nix
index 92a755e4da6c..c7b7222484c9 100644
--- a/pkgs/development/tools/parsing/tree-sitter/update.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/update.nix
@@ -358,6 +358,10 @@ let
       orga = "sourcegraph";
       repo = "tree-sitter-jsonnet";
     };
+    "tree-sitter-phpdoc" = {
+      orga = "claytonrcarter";
+      repo = "tree-sitter-phpdoc";
+    };
   };
 
   allGrammars =
