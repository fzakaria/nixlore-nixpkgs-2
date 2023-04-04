From: "arcnmx" <git@git.arcn.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] vimPlugins.coc-syntax: init at 1.2.4
Date: Tue, 04 Apr 2023 16:57:04 +0000
Message-ID: <224676.patch.075e29f9f2ab@nixpkgs.nixlore.dev>
In-Reply-To: <224676@nixpkgs.nixlore.dev>
References: <224676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224676/commits/075e29f9f2ab601ee69f543ca5aeeb2290ec570d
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
index cad9eb671336..ba94b064b138 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1516,6 +1516,7 @@ self: super: {
       "coc-sqlfluff"
       "coc-stylelint"
       "coc-sumneko-lua"
+      "coc-syntax"
       "coc-tabnine"
       "coc-texlab"
       "coc-toml"
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index d40c142aea9f..9141c08a7afc 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -95,6 +95,7 @@
 , "coc-stylelint"
 , "coc-sumneko-lua"
 , "coc-sqlfluff"
+, "coc-syntax"
 , "coc-tabnine"
 , "coc-texlab"
 , "coc-toml"
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index a7762d58cba6..bb7302ed3b2d 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -97125,6 +97125,24 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
+  coc-syntax = nodeEnv.buildNodePackage {
+    name = "coc-syntax";
+    packageName = "coc-syntax";
+    version = "1.2.4";
+    src = fetchurl {
+      url = "https://registry.npmjs.org/coc-syntax/-/coc-syntax-1.2.4.tgz";
+      sha512 = "XRCvFL8yjPvTID0XY0Y7JjzGk9Gl2g6NOEVezWIuoIE2Dk68upjOyldoCrm2rKBQC9ebTTK7xX9ZcWyKj7+Zcg==";
+    };
+    buildInputs = globalBuildInputs;
+    meta = {
+      description = "Syntax words completion source for coc.nvim";
+      homepage = "https://github.com/neoclide/coc-sources#readme";
+      license = "MIT";
+    };
+    production = true;
+    bypassCache = true;
+    reconstructLock = true;
+  };
   coc-tabnine = nodeEnv.buildNodePackage {
     name = "coc-tabnine";
     packageName = "coc-tabnine";
