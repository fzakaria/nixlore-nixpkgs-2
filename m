From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nodePackages.coc-cmake: init at 0.0.3
Date: Fri, 11 Dec 2020 02:26:52 +0000
Message-ID: <106621.patch.27a1af2fddc3@nixpkgs.nixlore.dev>
In-Reply-To: <106621@nixpkgs.nixlore.dev>
References: <106621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106621/commits/27a1af2fddc3dfd35bb04f361353676593bba836
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/node-packages.json           |  1 +
 .../node-packages/node-packages.nix            | 18 ++++++++++++++++++
 2 files changed, 19 insertions(+)

diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index ffc49ad89714..0f3e33844a1d 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -21,6 +21,7 @@
 , "clean-css-cli"
 , "clubhouse-cli"
 , "coc-clangd"
+, "coc-cmake"
 , "coc-css"
 , "coc-diagnostic"
 , "coc-emmet"
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index ef47416c0517..60f24c73aad4 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -64575,6 +64575,24 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
+  coc-cmake = nodeEnv.buildNodePackage {
+    name = "coc-cmake";
+    packageName = "coc-cmake";
+    version = "0.0.3";
+    src = fetchurl {
+      url = "https://registry.npmjs.org/coc-cmake/-/coc-cmake-0.0.3.tgz";
+      sha512 = "srXsVZZkGZ0jXsD9vgGU31jLspex0wgN5Kka8ym+J26KzXmIAngi5PNkHIe9MOprvqYXqIQBsEK6kRfNf95eQg==";
+    };
+    buildInputs = globalBuildInputs;
+    meta = {
+      description = "coc.nvim extension for cmake language";
+      homepage = "https://github.com/voldikss/coc-cmake#readme";
+      license = "MIT";
+    };
+    production = true;
+    bypassCache = true;
+    reconstructLock = true;
+  };
   coc-css = nodeEnv.buildNodePackage {
     name = "coc-css";
     packageName = "coc-css";
