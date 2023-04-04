From: "arcnmx" <git@git.arcn.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] vimPlugins.coc-tag: init at 1.2.5
Date: Tue, 04 Apr 2023 16:57:05 +0000
Message-ID: <224676.patch.08f0ad75bd67@nixpkgs.nixlore.dev>
In-Reply-To: <224676@nixpkgs.nixlore.dev>
References: <224676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224676/commits/08f0ad75bd679a6f7b568cd9fd64e5fcf743408a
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
index ba94b064b138..99b11f09d727 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1518,6 +1518,7 @@ self: super: {
       "coc-sumneko-lua"
       "coc-syntax"
       "coc-tabnine"
+      "coc-tag"
       "coc-texlab"
       "coc-toml"
       "coc-tslint"
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index 9141c08a7afc..becc85a68435 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -97,6 +97,7 @@
 , "coc-sqlfluff"
 , "coc-syntax"
 , "coc-tabnine"
+, "coc-tag"
 , "coc-texlab"
 , "coc-toml"
 , "coc-tslint"
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index bb7302ed3b2d..26d800447ae2 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -97160,6 +97160,24 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
+  coc-tag = nodeEnv.buildNodePackage {
+    name = "coc-tag";
+    packageName = "coc-tag";
+    version = "1.2.5";
+    src = fetchurl {
+      url = "https://registry.npmjs.org/coc-tag/-/coc-tag-1.2.5.tgz";
+      sha512 = "1YNb1C1h3iI5trkBn3L6fzm0yDmlt9BTOySHl651wgEyyCueZqZysIa+DHLUklZ2xgDy5szpWwUc598zKT/zlw==";
+    };
+    buildInputs = globalBuildInputs;
+    meta = {
+      description = "tag source for coc.nvim";
+      homepage = "https://github.com/neoclide/coc-sources#readme";
+      license = "MIT";
+    };
+    production = true;
+    bypassCache = true;
+    reconstructLock = true;
+  };
   coc-texlab = nodeEnv.buildNodePackage {
     name = "coc-texlab";
     packageName = "coc-texlab";
