From: "arcnmx" <git@git.arcn.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] vimPlugins.coc-dictionary: init at 1.2.2
Date: Tue, 04 Apr 2023 16:56:59 +0000
Message-ID: <224676.patch.dfea76145d9c@nixpkgs.nixlore.dev>
In-Reply-To: <224676@nixpkgs.nixlore.dev>
References: <224676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224676/commits/dfea76145d9c8606c673114d5d7b369996f431d3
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
index 579d01558dda..9e19b191063f 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1478,6 +1478,7 @@ self: super: {
       "coc-cmake"
       "coc-css"
       "coc-diagnostic"
+      "coc-dictionary"
       "coc-docker"
       "coc-emmet"
       "coc-eslint"
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index 511774ab54f1..9d08c931ed6d 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -57,6 +57,7 @@
 , "coc-cmake"
 , "coc-css"
 , "coc-diagnostic"
+, "coc-dictionary"
 , "coc-docker"
 , "coc-emmet"
 , "coc-eslint"
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index ebbf0ae2d25c..66bb397e68b6 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -95618,6 +95618,24 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
+  coc-dictionary = nodeEnv.buildNodePackage {
+    name = "coc-dictionary";
+    packageName = "coc-dictionary";
+    version = "1.2.2";
+    src = fetchurl {
+      url = "https://registry.npmjs.org/coc-dictionary/-/coc-dictionary-1.2.2.tgz";
+      sha512 = "FbcxcfBy+9ZJeNGJsS0c6RJf0Dyl3l5w+Nl4czcnVwXOYaNa350sqClZ7T3KP2oaLHeLVLHbbms8CDjZ3GNg0w==";
+    };
+    buildInputs = globalBuildInputs;
+    meta = {
+      description = "dictionary source for coc.nvim";
+      homepage = "https://github.com/neoclide/coc-sources#readme";
+      license = "MIT";
+    };
+    production = true;
+    bypassCache = true;
+    reconstructLock = true;
+  };
   coc-docker = nodeEnv.buildNodePackage {
     name = "coc-docker";
     packageName = "coc-docker";
