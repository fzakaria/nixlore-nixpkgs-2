From: "arcnmx" <git@git.arcn.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] vimPlugins.coc-omni: init at 1.2.4
Date: Tue, 04 Apr 2023 16:57:03 +0000
Message-ID: <224676.patch.1581397afa9a@nixpkgs.nixlore.dev>
In-Reply-To: <224676@nixpkgs.nixlore.dev>
References: <224676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224676/commits/1581397afa9a3eaac809ede2482fcd50305c3857
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/overrides.nix          |  1 +
 .../node-packages/node-packages.json           |  1 +
 .../node-packages/node-packages.nix            | 18 ++++++++++++++++++
 3 files changed, 20 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index d3abf0fc7389..cad9eb671336 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1500,6 +1500,7 @@ self: super: {
       "coc-markdownlint"
       "coc-metals"
       "coc-neosnippet"
+      "coc-omni"
       "coc-pairs"
       "coc-prettier"
       "coc-pyright"
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index 69fae5cde45a..d40c142aea9f 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -79,6 +79,7 @@
 , "coc-markdownlint"
 , "coc-metals"
 , "coc-neosnippet"
+, "coc-omni"
 , "coc-pairs"
 , "coc-prettier"
 , "coc-pyright"
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index a5ff7f4daa95..a7762d58cba6 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -96336,6 +96336,24 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
+  coc-omni = nodeEnv.buildNodePackage {
+    name = "coc-omni";
+    packageName = "coc-omni";
+    version = "1.2.4";
+    src = fetchurl {
+      url = "https://registry.npmjs.org/coc-omni/-/coc-omni-1.2.4.tgz";
+      sha512 = "MZXSCv9Z3BoWJfy7Wjv8f2x33ryOEIqCB7zg2E+etRWKRrSRRDSNaRP5Y3oWIChISO/yItmnBfHSKeyaRrA28g==";
+    };
+    buildInputs = globalBuildInputs;
+    meta = {
+      description = "omni source for coc.nvim";
+      homepage = "https://github.com/neoclide/coc-sources#readme";
+      license = "MIT";
+    };
+    production = true;
+    bypassCache = true;
+    reconstructLock = true;
+  };
   coc-pairs = nodeEnv.buildNodePackage {
     name = "coc-pairs";
     packageName = "coc-pairs";
