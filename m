From: "arcnmx" <git@git.arcn.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] vimPlugins.coc-neosnippet: init at 1.2.2
Date: Tue, 04 Apr 2023 16:57:02 +0000
Message-ID: <224676.patch.ed058115a721@nixpkgs.nixlore.dev>
In-Reply-To: <224676@nixpkgs.nixlore.dev>
References: <224676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224676/commits/ed058115a7218cb31c43cf3b73a8fe9ced6f1231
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
index 8919c58d53ca..d3abf0fc7389 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1499,6 +1499,7 @@ self: super: {
       "coc-ltex"
       "coc-markdownlint"
       "coc-metals"
+      "coc-neosnippet"
       "coc-pairs"
       "coc-prettier"
       "coc-pyright"
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index 133de13bdc58..69fae5cde45a 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -78,6 +78,7 @@
 , "coc-ltex"
 , "coc-markdownlint"
 , "coc-metals"
+, "coc-neosnippet"
 , "coc-pairs"
 , "coc-prettier"
 , "coc-pyright"
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index 173d0c2da2b3..a5ff7f4daa95 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -96318,6 +96318,24 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
+  coc-neosnippet = nodeEnv.buildNodePackage {
+    name = "coc-neosnippet";
+    packageName = "coc-neosnippet";
+    version = "1.2.2";
+    src = fetchurl {
+      url = "https://registry.npmjs.org/coc-neosnippet/-/coc-neosnippet-1.2.2.tgz";
+      sha512 = "zsK3F4xewxGupHHtn25HsYN1Zu00a4nSfXr3mjoKinbFJAFrL4nVcQWZQueRiuq5GO4mwDC+aAwFrbw8wW0F5g==";
+    };
+    buildInputs = globalBuildInputs;
+    meta = {
+      description = "neosnippet source for coc.nvim";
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
