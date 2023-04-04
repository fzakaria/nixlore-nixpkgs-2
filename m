From: "arcnmx" <git@git.arcn.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] vimPlugins.coc-emoji: init at 1.3.1
Date: Tue, 04 Apr 2023 16:57:00 +0000
Message-ID: <224676.patch.304e8592b26e@nixpkgs.nixlore.dev>
In-Reply-To: <224676@nixpkgs.nixlore.dev>
References: <224676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224676/commits/304e8592b26e053e843a7d7bf8e454cef5e826ae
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
index 9e19b191063f..336546622448 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1481,6 +1481,7 @@ self: super: {
       "coc-dictionary"
       "coc-docker"
       "coc-emmet"
+      "coc-emoji"
       "coc-eslint"
       "coc-explorer"
       "coc-flutter"
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index 9d08c931ed6d..1ce586ce252f 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -60,6 +60,7 @@
 , "coc-dictionary"
 , "coc-docker"
 , "coc-emmet"
+, "coc-emoji"
 , "coc-eslint"
 , "coc-explorer"
 , "coc-flutter"
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index 66bb397e68b6..4791f9db8a28 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -95693,6 +95693,24 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
+  coc-emoji = nodeEnv.buildNodePackage {
+    name = "coc-emoji";
+    packageName = "coc-emoji";
+    version = "1.3.1";
+    src = fetchurl {
+      url = "https://registry.npmjs.org/coc-emoji/-/coc-emoji-1.3.1.tgz";
+      sha512 = "icW6VKp22YywILmJOVmKLexWhxvT1wexBM4SIyR2wT0lrlwXzojJ5vQ9zxzS+rpmzdIK8Wx47LzXdpso1bVlyA==";
+    };
+    buildInputs = globalBuildInputs;
+    meta = {
+      description = "emoji source for coc.nvim";
+      homepage = "https://github.com/neoclide/coc-sources#readme";
+      license = "MIT";
+    };
+    production = true;
+    bypassCache = true;
+    reconstructLock = true;
+  };
   coc-eslint = nodeEnv.buildNodePackage {
     name = "coc-eslint";
     packageName = "coc-eslint";
