From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] squoosh-cli: use buildNpmPackage
Date: Thu, 17 Aug 2023 19:05:01 +0000
Message-ID: <249793.patch.0b1a18e69d5f@nixpkgs.nixlore.dev>
In-Reply-To: <249793@nixpkgs.nixlore.dev>
References: <249793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249793/commits/0b1a18e69d5f90426461dfab1f0779a633701aaa
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/aliases.nix    |  1 +
 .../node-packages/main-programs.nix           |  1 -
 .../node-packages/node-packages.json          |  1 -
 .../node-packages/node-packages.nix           | 56 -------------------
 pkgs/tools/graphics/squoosh-cli/default.nix   | 30 ++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 6 files changed, 33 insertions(+), 58 deletions(-)
 create mode 100644 pkgs/tools/graphics/squoosh-cli/default.nix

diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
index ef2f132a2f2f..c317119b0b06 100644
--- a/pkgs/development/node-packages/aliases.nix
+++ b/pkgs/development/node-packages/aliases.nix
@@ -43,6 +43,7 @@ mapAliases {
   "@githubnext/github-copilot-cli" = pkgs.github-copilot-cli; # Added 2023-05-02
   "@google/clasp" = pkgs.google-clasp; # Added 2023-05-07
   "@nestjs/cli" = pkgs.nest-cli; # Added 2023-05-06
+  "@squoosh/cli" = pkgs.squoosh-cli; # added 2023-08-17
   antennas = pkgs.antennas; # added 2023-07-30
   balanceofsatoshis = pkgs.balanceofsatoshis; # added 2023-07-31
   bibtex-tidy = pkgs.bibtex-tidy; # added 2023-07-30
diff --git a/pkgs/development/node-packages/main-programs.nix b/pkgs/development/node-packages/main-programs.nix
index d9d52c777b45..7c0af5e5a815 100644
--- a/pkgs/development/node-packages/main-programs.nix
+++ b/pkgs/development/node-packages/main-programs.nix
@@ -4,7 +4,6 @@
   "@antfu/ni" = "ni";
   "@electron-forge/cli" = "electron-forge";
   "@microsoft/rush" = "rush";
-  "@squoosh/cli" = "squoosh-cli";
   "@webassemblyjs/cli-1.11.1" = "wasm2wast";
   coffee-script = "coffee";
   vue-cli = "vue";
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index 16bde703ebba..fed72f01d8d7 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -13,7 +13,6 @@
 , "@microsoft/rush"
 , "@nerdwallet/shepherd"
 , "@shopify/cli"
-, "@squoosh/cli"
 , "@tailwindcss/aspect-ratio"
 , "@tailwindcss/forms"
 , "@tailwindcss/language-server"
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index 153b9e23f41c..ba38a6f21e7d 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -85684,62 +85684,6 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
-  "@squoosh/cli" = nodeEnv.buildNodePackage {
-    name = "_at_squoosh_slash_cli";
-    packageName = "@squoosh/cli";
-    version = "0.7.3";
-    src = fetchurl {
-      url = "https://registry.npmjs.org/@squoosh/cli/-/cli-0.7.3.tgz";
-      sha512 = "mU/iWbVWqLXX+gJJa4RBl5U4LdKYaiD9cmxW7bjyw8EEFAuMXFDGAQcq7hEvUZwoP5Em5s7sjimBPirSBJQ87g==";
-    };
-    dependencies = [
-      sources."@squoosh/lib-0.4.1"
-      sources."ansi-regex-5.0.1"
-      sources."ansi-styles-4.3.0"
-      sources."base64-js-1.5.1"
-      sources."bl-4.1.0"
-      sources."buffer-5.7.1"
-      sources."chalk-4.1.2"
-      sources."cli-cursor-3.1.0"
-      sources."cli-spinners-2.9.0"
-      sources."clone-1.0.4"
-      sources."color-convert-2.0.1"
-      sources."color-name-1.1.4"
-      sources."commander-7.2.0"
-      sources."defaults-1.0.4"
-      sources."has-flag-4.0.0"
-      sources."ieee754-1.2.1"
-      sources."inherits-2.0.4"
-      sources."is-interactive-1.0.0"
-      sources."is-unicode-supported-0.1.0"
-      sources."json5-2.2.3"
-      sources."kleur-4.1.5"
-      sources."log-symbols-4.1.0"
-      sources."mimic-fn-2.1.0"
-      sources."onetime-5.1.2"
-      sources."ora-5.4.1"
-      sources."readable-stream-3.6.2"
-      sources."restore-cursor-3.1.0"
-      sources."safe-buffer-5.2.1"
-      sources."signal-exit-3.0.7"
-      sources."string_decoder-1.3.0"
-      sources."strip-ansi-6.0.1"
-      sources."supports-color-7.2.0"
-      sources."util-deprecate-1.0.2"
-      sources."wasm-feature-detect-1.5.1"
-      sources."wcwidth-1.0.1"
-      sources."web-streams-polyfill-3.2.1"
-    ];
-    buildInputs = globalBuildInputs;
-    meta = {
-      description = "A CLI for Squoosh";
-      homepage = "https://github.com/GoogleChromeLabs/squoosh";
-      license = "Apache-2.0";
-    };
-    production = true;
-    bypassCache = true;
-    reconstructLock = true;
-  };
   "@tailwindcss/aspect-ratio" = nodeEnv.buildNodePackage {
     name = "_at_tailwindcss_slash_aspect-ratio";
     packageName = "@tailwindcss/aspect-ratio";
diff --git a/pkgs/tools/graphics/squoosh-cli/default.nix b/pkgs/tools/graphics/squoosh-cli/default.nix
new file mode 100644
index 000000000000..7a08f5e6b239
--- /dev/null
+++ b/pkgs/tools/graphics/squoosh-cli/default.nix
@@ -0,0 +1,30 @@
+{ lib
+, buildNpmPackage
+, fetchFromGitHub
+}:
+
+buildNpmPackage rec {
+  pname = "squoosh-cli";
+  version = "0.7.3";
+
+  src = fetchFromGitHub {
+    owner = "GoogleChromeLabs";
+    repo = "squoosh";
+    rev = "918c596cba36a46ff3d7aa8ffd69580bd22528e2";
+    hash = "sha256-LYpNT8DvtAbdGJ/j8fLEnnruAJoJtQ2H6qm8WPCEXnI=";
+  };
+
+  sourceRoot = "${src.name}/cli";
+
+  npmDepsHash = "sha256-UcqQA4gHQKZu/c+39vXupQWl/HliTtyex8cP6lQ1TMc=";
+
+  dontNpmBuild = true;
+
+  meta = {
+    description = "Make images smaller using best-in-class codecs";
+    homepage = "https://github.com/GoogleChromeLabs/squoosh";
+    license = lib.licenses.asl20;
+    mainProgram = "squoosh-cli";
+    maintainers = with lib.maintainers; [ kidonng ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e84c8e7d19d2..7601f9ac092a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13261,6 +13261,8 @@ with pkgs;
 
   squashfuse = callPackage ../tools/filesystems/squashfuse { };
 
+  squoosh-cli = callPackage ../tools/graphics/squoosh-cli { };
+
   srt-live-server = callPackage ../applications/video/srt-live-server { };
 
   srt-to-vtt-cl = callPackage ../tools/cd-dvd/srt-to-vtt-cl { };
