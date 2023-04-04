From: "arcnmx" <git@git.arcn.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] vimPlugins.coc-word: init at 1.2.2
Date: Tue, 04 Apr 2023 16:57:06 +0000
Message-ID: <224676.patch.d3a77e839552@nixpkgs.nixlore.dev>
In-Reply-To: <224676@nixpkgs.nixlore.dev>
References: <224676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224676/commits/d3a77e83955210e75dedcea65c2fb83a67d38ac0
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
index 99b11f09d727..79d7ec7cb081 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1528,6 +1528,7 @@ self: super: {
       "coc-vetur"
       "coc-vimlsp"
       "coc-vimtex"
+      "coc-word"
       "coc-wxml"
       "coc-yaml"
       "coc-yank"
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index becc85a68435..fe4002f0a298 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -107,6 +107,7 @@
 , "coc-vetur"
 , "coc-vimlsp"
 , "coc-vimtex"
+, "coc-word"
 , "coc-wxml"
 , "coc-yaml"
 , "coc-yank"
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index 26d800447ae2..2c94919fed4e 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -97600,6 +97600,24 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
+  coc-word = nodeEnv.buildNodePackage {
+    name = "coc-word";
+    packageName = "coc-word";
+    version = "1.2.2";
+    src = fetchurl {
+      url = "https://registry.npmjs.org/coc-word/-/coc-word-1.2.2.tgz";
+      sha512 = "+qSB6KVXTRPeC6UDZHt8CyEO2OPVEjVda2eXqNuR8VJ7gdSCsUOkL1dorbIvQUuOVWBlN4Pdlad7UZoHSqRJvw==";
+    };
+    buildInputs = globalBuildInputs;
+    meta = {
+      description = "word source for coc.nvim";
+      homepage = "https://github.com/neoclide/coc-sources#readme";
+      license = "MIT";
+    };
+    production = true;
+    bypassCache = true;
+    reconstructLock = true;
+  };
   coc-wxml = nodeEnv.buildNodePackage {
     name = "coc-wxml";
     packageName = "coc-wxml";
