From: "arcnmx" <git@git.arcn.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] vimPlugins.coc-gocode: init at 1.2.4
Date: Tue, 04 Apr 2023 16:57:01 +0000
Message-ID: <224676.patch.51051e04eb1a@nixpkgs.nixlore.dev>
In-Reply-To: <224676@nixpkgs.nixlore.dev>
References: <224676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224676/commits/51051e04eb1a43ab2b80557b1e8786a82d79eef4
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/overrides.nix         |  1 +
 .../node-packages/node-packages.json          |  1 +
 .../node-packages/node-packages.nix           | 22 +++++++++++++++++++
 3 files changed, 24 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 336546622448..8919c58d53ca 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1487,6 +1487,7 @@ self: super: {
       "coc-flutter"
       "coc-git"
       "coc-go"
+      "coc-gocode"
       "coc-haxe"
       "coc-highlight"
       "coc-html"
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index 1ce586ce252f..133de13bdc58 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -66,6 +66,7 @@
 , "coc-flutter"
 , "coc-git"
 , "coc-go"
+, "coc-gocode"
 , "coc-haxe"
 , "coc-highlight"
 , "coc-html"
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index 4791f9db8a28..173d0c2da2b3 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -95871,6 +95871,28 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
+  coc-gocode = nodeEnv.buildNodePackage {
+    name = "coc-gocode";
+    packageName = "coc-gocode";
+    version = "1.2.4";
+    src = fetchurl {
+      url = "https://registry.npmjs.org/coc-gocode/-/coc-gocode-1.2.4.tgz";
+      sha512 = "aj5CGtUiDERlESkD4Q/nSfpusdHCdhkAeS+jVnmd82YsQaVALLj9eS6PQk+YOnhOMRXs4tFb8vRR6JLloPVopg==";
+    };
+    dependencies = [
+      sources."isexe-2.0.0"
+      sources."which-1.3.1"
+    ];
+    buildInputs = globalBuildInputs;
+    meta = {
+      description = "gocode source for coc.nvim";
+      homepage = "https://github.com/neoclide/coc-sources#readme";
+      license = "MIT";
+    };
+    production = true;
+    bypassCache = true;
+    reconstructLock = true;
+  };
   coc-haxe = nodeEnv.buildNodePackage {
     name = "coc-haxe";
     packageName = "coc-haxe";
