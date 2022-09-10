From: "Robin Townsend" <robin@robin.town>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nodePackages."@typescript-eslint/parser": init
Date: Sat, 10 Sep 2022 18:36:08 +0000
Message-ID: <190707.patch.e1152bee225e@nixpkgs.nixlore.dev>
In-Reply-To: <190707@nixpkgs.nixlore.dev>
References: <190707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190707/commits/e1152bee225e918898ce4097ef0e05ebc9560f89
X-GitHub-Login: robintown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/node-packages.json          |  1 +
 .../node-packages/node-packages.nix           | 81 +++++++++++++++----
 2 files changed, 65 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index 807b587b9d78..21b05d64d680 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -19,6 +19,7 @@
 , "@tailwindcss/language-server"
 , "@tailwindcss/line-clamp"
 , "@tailwindcss/typography"
+, "@typescript-eslint/parser"
 , "@uppy/companion"
 , "@vue/cli"
 , {"@webassemblyjs/cli": "1.11.1"}
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index f3abf049d5b5..4db18dffbf5c 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -13630,15 +13630,6 @@ let
         sha512 = "Cxwpt2SfTzTtXcfOlzGEee8O+c+MmUgGrNiBcXnuWxuFJHe6a5Hz7qwhwe5OgaSYI0IJvkLqWX1ASG+cJOkEiA==";
       };
     };
-    "ansi-styles-6.1.0" = {
-      name = "ansi-styles";
-      packageName = "ansi-styles";
-      version = "6.1.0";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/ansi-styles/-/ansi-styles-6.1.0.tgz";
-        sha512 = "VbqNsoz55SYGczauuup0MFUyXNQviSpFTj1RQtFzmQLk18qbVSpTFFGMT293rmDaQuKCT6InmbuEyUne4mTuxQ==";
-      };
-    };
     "ansi-styles-6.1.1" = {
       name = "ansi-styles";
       packageName = "ansi-styles";
@@ -79735,6 +79726,62 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
+  "@typescript-eslint/parser" = nodeEnv.buildNodePackage {
+    name = "_at_typescript-eslint_slash_parser";
+    packageName = "@typescript-eslint/parser";
+    version = "5.36.2";
+    src = fetchurl {
+      url = "https://registry.npmjs.org/@typescript-eslint/parser/-/parser-5.36.2.tgz";
+      sha512 = "qS/Kb0yzy8sR0idFspI9Z6+t7mqk/oRjnAYfewG+VN73opAUvmYL3oPIMmgOX6CnQS6gmVIXGshlb5RY/R22pA==";
+    };
+    dependencies = [
+      sources."@nodelib/fs.scandir-2.1.5"
+      sources."@nodelib/fs.stat-2.0.5"
+      sources."@nodelib/fs.walk-1.2.8"
+      sources."@typescript-eslint/scope-manager-5.36.2"
+      sources."@typescript-eslint/types-5.36.2"
+      sources."@typescript-eslint/typescript-estree-5.36.2"
+      sources."@typescript-eslint/visitor-keys-5.36.2"
+      sources."array-union-2.1.0"
+      sources."braces-3.0.2"
+      sources."debug-4.3.4"
+      sources."dir-glob-3.0.1"
+      sources."eslint-visitor-keys-3.3.0"
+      sources."fast-glob-3.2.12"
+      sources."fastq-1.13.0"
+      sources."fill-range-7.0.1"
+      sources."glob-parent-5.1.2"
+      sources."globby-11.1.0"
+      sources."ignore-5.2.0"
+      sources."is-extglob-2.1.1"
+      sources."is-glob-4.0.3"
+      sources."is-number-7.0.0"
+      sources."lru-cache-6.0.0"
+      sources."merge2-1.4.1"
+      sources."micromatch-4.0.5"
+      sources."ms-2.1.2"
+      sources."path-type-4.0.0"
+      sources."picomatch-2.3.1"
+      sources."queue-microtask-1.2.3"
+      sources."reusify-1.0.4"
+      sources."run-parallel-1.2.0"
+      sources."semver-7.3.7"
+      sources."slash-3.0.0"
+      sources."to-regex-range-5.0.1"
+      sources."tslib-1.14.1"
+      sources."tsutils-3.21.0"
+      sources."yallist-4.0.0"
+    ];
+    buildInputs = globalBuildInputs;
+    meta = {
+      description = "An ESLint custom parser which leverages TypeScript ESTree";
+      homepage = "https://github.com/typescript-eslint/typescript-eslint#readme";
+      license = "BSD-2-Clause";
+    };
+    production = true;
+    bypassCache = true;
+    reconstructLock = true;
+  };
   "@uppy/companion" = nodeEnv.buildNodePackage {
     name = "_at_uppy_slash_companion";
     packageName = "@uppy/companion";
@@ -83222,7 +83269,7 @@ in
         dependencies = [
           sources."ansi-escapes-5.0.0"
           sources."ansi-regex-6.0.1"
-          sources."ansi-styles-6.1.0"
+          sources."ansi-styles-6.1.1"
           sources."chalk-5.0.1"
           sources."cli-cursor-4.0.0"
           sources."cli-width-4.0.0"
@@ -86878,10 +86925,10 @@ in
   coc-git = nodeEnv.buildNodePackage {
     name = "coc-git";
     packageName = "coc-git";
-    version = "2.5.2";
+    version = "2.5.3";
     src = fetchurl {
-      url = "https://registry.npmjs.org/coc-git/-/coc-git-2.5.2.tgz";
-      sha512 = "VwC7zXT4jS9QcdSP0PUCThlSF1MVEKz4PqiShUT68Z4iU8QaXoxeLyAirLAaaHOQFC5BufYucB5HBDEY/zCiOw==";
+      url = "https://registry.npmjs.org/coc-git/-/coc-git-2.5.3.tgz";
+      sha512 = "wfMi4xA507oSXqXp2Ey2I3MnNZVFooSNLuIU4/JUCepW+B2o0qBGfWfogQitw8FNyMIfSLKO/IurXQaYUnA79Q==";
     };
     buildInputs = globalBuildInputs;
     meta = {
@@ -100483,7 +100530,7 @@ in
       sources."signal-exit-3.0.7"
       (sources."slice-ansi-5.0.0" // {
         dependencies = [
-          sources."ansi-styles-6.1.0"
+          sources."ansi-styles-6.1.1"
         ];
       })
       sources."spdx-correct-3.1.1"
@@ -116020,10 +116067,10 @@ in
   npm-check-updates = nodeEnv.buildNodePackage {
     name = "npm-check-updates";
     packageName = "npm-check-updates";
-    version = "16.1.1";
+    version = "16.1.2";
     src = fetchurl {
-      url = "https://registry.npmjs.org/npm-check-updates/-/npm-check-updates-16.1.1.tgz";
-      sha512 = "wdqqq/715pZa15QVNU1HpzNpz3kaXV9hEOP/p1v2dddzinsbOrGaxC7WHck1IKXDK9IN0ZIgx9AW3sPGiNpROQ==";
+      url = "https://registry.npmjs.org/npm-check-updates/-/npm-check-updates-16.1.2.tgz";
+      sha512 = "6ZnDkrGkQQ+tnCeMXIO7sxdTWwXiodzO02sOtyZzj9HbJqAf4qY0wdmTEkG7wBNggwlIksVxgyjCzSejMdv6qg==";
     };
     dependencies = [
       sources."@gar/promisify-1.1.3"
