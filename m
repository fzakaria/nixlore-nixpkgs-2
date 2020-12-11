From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nodePackages.coc-clangd: init at 0.6.0
Date: Fri, 11 Dec 2020 02:26:51 +0000
Message-ID: <106621.patch.ec870f88d7dc@nixpkgs.nixlore.dev>
In-Reply-To: <106621@nixpkgs.nixlore.dev>
References: <106621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106621/commits/ec870f88d7dcc096047923f6f449f1f1ee8a4649
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/node-packages.json           |  1 +
 .../node-packages/node-packages.nix            | 18 ++++++++++++++++++
 2 files changed, 19 insertions(+)

diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index 2982b6446846..ffc49ad89714 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -20,6 +20,7 @@
 , "castnow"
 , "clean-css-cli"
 , "clubhouse-cli"
+, "coc-clangd"
 , "coc-css"
 , "coc-diagnostic"
 , "coc-emmet"
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index aaf011d5e955..ef47416c0517 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -64557,6 +64557,24 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
+  coc-clangd = nodeEnv.buildNodePackage {
+    name = "coc-clangd";
+    packageName = "coc-clangd";
+    version = "0.6.0";
+    src = fetchurl {
+      url = "https://registry.npmjs.org/coc-clangd/-/coc-clangd-0.6.0.tgz";
+      sha512 = "yfeBgBa9z85G2uRAETocfdvFTuPhHemG/VBza9zQZJ1bqu/OsxRVb2o7Lf9ccob62cjE0ReF3qW0JrICFarv3w==";
+    };
+    buildInputs = globalBuildInputs;
+    meta = {
+      description = "clangd extension for coc.nvim";
+      homepage = "https://github.com/clangd/coc-clangd#readme";
+      license = "Apache-2.0 WITH LLVM-exception";
+    };
+    production = true;
+    bypassCache = true;
+    reconstructLock = true;
+  };
   coc-css = nodeEnv.buildNodePackage {
     name = "coc-css";
     packageName = "coc-css";
