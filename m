From: "ercao" <vip@ercao.cn>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nodePackages: add prettierd
Date: Thu, 10 Feb 2022 14:29:17 +0000
Message-ID: <158973.patch.ac1c85391e28@nixpkgs.nixlore.dev>
In-Reply-To: <158973@nixpkgs.nixlore.dev>
References: <158973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158973/commits/ac1c85391e288b553b41ae904e2ed96623d4179a
X-GitHub-Login: O8888
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: ercao <vip@ercao.cn>
---
 pkgs/development/node-packages/default.nix    |  92 ++-
 .../node-packages/node-packages.json          | 751 +++++++++---------
 pkgs/top-level/all-packages.nix               |  29 +-
 3 files changed, 449 insertions(+), 423 deletions(-)

diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
index 80891e4293be..c8254e5fa5cd 100644
--- a/pkgs/development/node-packages/default.nix
+++ b/pkgs/development/node-packages/default.nix
@@ -15,6 +15,18 @@ let
       '';
     };
 
+    prettierd = super."@fsouza/prettierd".override {
+      name = "prettierd";
+    };
+
+    nest = super."@nestjs/cli".override {
+      name = "nest";
+    };
+
+    tailwindcss-language-server = super."@tailwindcss/language-server".override {
+      name = "tailwindcss-language-server";
+    };
+
     autoprefixer = super.autoprefixer.override {
       nativeBuildInputs = [ pkgs.makeWrapper ];
       postInstall = ''
@@ -167,7 +179,7 @@ let
     });
 
     insect = super.insect.override (drv: {
-      nativeBuildInputs = drv.nativeBuildInputs or [] ++ [ pkgs.psc-package self.pulp ];
+      nativeBuildInputs = drv.nativeBuildInputs or [ ] ++ [ pkgs.psc-package self.pulp ];
     });
 
     intelephense = super.intelephense.override {
@@ -187,7 +199,7 @@ let
       '';
     });
 
-    makam =  super.makam.override {
+    makam = super.makam.override {
       buildInputs = [ pkgs.nodejs pkgs.makeWrapper ];
       postFixup = ''
         wrapProgram "$out/bin/makam" --prefix PATH : ${pkgs.lib.makeBinPath [ pkgs.nodejs ]}
@@ -273,18 +285,19 @@ let
     };
 
     mermaid-cli = super."@mermaid-js/mermaid-cli".override (
-    if stdenv.isDarwin
-    then {}
-    else {
-      nativeBuildInputs = [ pkgs.makeWrapper ];
-      prePatch = ''
-        export PUPPETEER_SKIP_CHROMIUM_DOWNLOAD=1
-      '';
-      postInstall = ''
-        wrapProgram $out/bin/mmdc \
-        --set PUPPETEER_EXECUTABLE_PATH ${pkgs.chromium.outPath}/bin/chromium
-      '';
-    });
+      if stdenv.isDarwin
+      then { }
+      else {
+        nativeBuildInputs = [ pkgs.makeWrapper ];
+        prePatch = ''
+          export PUPPETEER_SKIP_CHROMIUM_DOWNLOAD=1
+        '';
+        postInstall = ''
+          wrapProgram $out/bin/mmdc \
+          --set PUPPETEER_EXECUTABLE_PATH ${pkgs.chromium.outPath}/bin/chromium
+        '';
+      }
+    );
 
     pnpm = super.pnpm.override {
       nativeBuildInputs = [ pkgs.makeWrapper ];
@@ -293,16 +306,18 @@ let
         sed 's/"link:/"file:/g' --in-place package.json
       '';
 
-      postInstall = let
-        pnpmLibPath = pkgs.lib.makeBinPath [
-          nodejs.passthru.python
-          nodejs
-        ];
-      in ''
-        for prog in $out/bin/*; do
-          wrapProgram "$prog" --prefix PATH : ${pnpmLibPath}
-        done
-      '';
+      postInstall =
+        let
+          pnpmLibPath = pkgs.lib.makeBinPath [
+            nodejs.passthru.python
+            nodejs
+          ];
+        in
+        ''
+          for prog in $out/bin/*; do
+            wrapProgram "$prog" --prefix PATH : ${pnpmLibPath}
+          done
+        '';
     };
 
     postcss-cli = super.postcss-cli.override {
@@ -344,7 +359,7 @@ let
       npmFlags = "--ignore-scripts";
 
       nativeBuildInputs = [ pkgs.makeWrapper ];
-      postInstall =  ''
+      postInstall = ''
         wrapProgram "$out/bin/pulp" --suffix PATH : ${pkgs.lib.makeBinPath [
           pkgs.purescript
         ]}
@@ -431,19 +446,19 @@ let
     };
 
     vega-lite = super.vega-lite.override {
-        postInstall = ''
-          cd node_modules
-          for dep in ${self.vega-cli}/lib/node_modules/vega-cli/node_modules/*; do
-            if [[ ! -d $dep ]]; then
-              ln -s "${self.vega-cli}/lib/node_modules/vega-cli/node_modules/$dep"
-            fi
-          done
-        '';
-        passthru.tests = {
-          simple-execution = pkgs.callPackage ./package-tests/vega-lite.nix {
-            inherit (self) vega-lite;
-          };
+      postInstall = ''
+        cd node_modules
+        for dep in ${self.vega-cli}/lib/node_modules/vega-cli/node_modules/*; do
+          if [[ ! -d $dep ]]; then
+            ln -s "${self.vega-cli}/lib/node_modules/vega-cli/node_modules/$dep"
+          fi
+        done
+      '';
+      passthru.tests = {
+        simple-execution = pkgs.callPackage ./package-tests/vega-lite.nix {
+          inherit (self) vega-lite;
         };
+      };
     };
 
     webtorrent-cli = super.webtorrent-cli.override {
@@ -502,4 +517,5 @@ let
       ];
     };
   };
-in self
+in
+self
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index e4b9e6f402aa..e70f520456a9 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -1,374 +1,381 @@
 [
-  "@angular/cli"
-, "@antfu/ni"
-, "@antora/cli"
-, "@antora/site-generator-default"
-, "@astrojs/language-server"
-, "@bitwarden/cli"
-, "@commitlint/cli"
-, "@commitlint/config-conventional"
-, "@hyperspace/cli"
-, "@medable/mdctl-cli"
-, "@nerdwallet/shepherd"
-, "@nestjs/cli"
-, "@squoosh/cli"
-, "@tailwindcss/language-server"
-, "@uppy/companion"
-, "@vue/cli"
-, "@webassemblyjs/cli"
-, "@webassemblyjs/repl"
-, "@webassemblyjs/wasm-strip"
-, "@webassemblyjs/wasm-text-gen"
-, "@webassemblyjs/wast-refmt"
-, "alex"
-, "alloy"
-, "antennas"
-, "asar"
-, "audiosprite"
-, "autoprefixer"
-, "aws-azure-login"
-, "awesome-lint"
-, "balanceofsatoshis"
-, "bash-language-server"
-, "beancount-langserver"
-, "bower"
-, "bower2nix"
-, "browserify"
-, "browser-sync"
-, "btc-rpc-explorer"
-, "castnow"
-, "carbon-now-cli"
-, "cdk8s-cli"
-, "cdktf-cli"
-, "clean-css-cli"
-, "clipboard-cli"
-, "clubhouse-cli"
-, "coc-clangd"
-, "coc-cmake"
-, "coc-css"
-, "coc-diagnostic"
-, "coc-emmet"
-, "coc-eslint"
-, "coc-explorer"
-, "coc-git"
-, "coc-go"
-, "coc-highlight"
-, "coc-html"
-, "coc-imselect"
-, "coc-java"
-, "coc-jest"
-, "coc-json"
-, "coc-lists"
-, "coc-markdownlint"
-, "coc-metals"
-, "coc-pairs"
-, "coc-prettier"
-, "coc-pyright"
-, "coc-python"
-, "coc-r-lsp"
-, "coc-rls"
-, "coc-rust-analyzer"
-, "coc-smartf"
-, "coc-snippets"
-, "coc-solargraph"
-, "coc-stylelint"
-, "coc-tabnine"
-, "coc-texlab"
-, "coc-tslint"
-, "coc-tslint-plugin"
-, "coc-tsserver"
-, "coc-ultisnips"
-, "coc-vetur"
-, "coc-vimlsp"
-, "coc-vimtex"
-, "coc-wxml"
-, "coc-yaml"
-, "coc-yank"
-, "code-theme-converter"
-, "coffee-script"
-, "coinmon"
-, "concurrently"
-, "configurable-http-proxy"
-, "conventional-changelog-cli"
-, "cordova"
-, "cpy-cli"
-, "create-cycle-app"
-, "create-react-app"
-, "create-react-native-app"
-, "cspell"
-, "csslint"
-, "dat"
-, "degit"
-, {"deltachat-desktop": "../../applications/networking/instant-messengers/deltachat-desktop"}
-, "dhcp"
-, "diagnostic-languageserver"
-, "dockerfile-language-server-nodejs"
-, "elasticdump"
-, "@electron-forge/cli"
-, "elm-oracle"
-, "emoj"
-, "emojione"
-, {"epgstation": "../../applications/video/epgstation"}
-, "escape-string-regexp"
-, "eslint"
-, "eslint_d"
-, "esy"
-, "expo-cli"
-, "fast-cli"
-, "fauna-shell"
-, "firebase-tools"
-, "fixjson"
-, "fkill-cli"
-, "fleek-cli"
-, "flood"
-, "forever"
-, "fx"
-, "ganache-cli"
-, "gatsby-cli"
-, "generator-code"
-, "get-graphql-schema"
-, "git-run"
-, "git-ssb"
-, "git-standup"
-, "@gitbeaker/cli"
-, "gitmoji-cli"
-, "glob"
-, "gramma"
-, "graphql-cli"
-, "graphqurl"
-, "grunt-cli"
-, "makam"
-, "meshcommander"
-, "gqlint"
-, "gtop"
-, "gulp"
-, "gulp-cli"
-, "he"
-, "html-minifier"
-, "htmlhint"
-, "http-server"
-, "hsd"
-, "hs-airdrop"
-, "hs-client"
-, "hueadm"
-, "hyperpotamus"
-, "ijavascript"
-, "inliner"
-, "imapnotify"
-, "indium"
-, "insect"
-, "intelephense"
-, "ionic"
-, {"iosevka": "https://github.com/be5invis/Iosevka/archive/v11.0.1.tar.gz"}
-, "jake"
-, "javascript-typescript-langserver"
-, "joplin"
-, "js-beautify"
-, "js-yaml"
-, "jsdoc"
-, "jshint"
-, "json"
-, "json-diff"
-, "json-refs"
-, "json-server"
-, "jsonlint"
-, "jsonplaceholder"
-, "kaput-cli"
-, "katex"
-, "karma"
-, "keyoxide"
-, "lcov-result-merger"
-, "leetcode-cli"
-, "vsc-leetcode-cli"
-, "lerna"
-, "less"
-, "less-plugin-clean-css"
-, "live-server"
-, "livedown"
-, "lodash"
-, {"lumo-build-deps": "../interpreters/clojurescript/lumo" }
-, "lua-fmt"
-, "madoko"
-, "manta"
-, "markdownlint-cli"
-, "markdownlint-cli2"
-, "markdown-link-check"
-, {"markdown-preview-nvim": "../../misc/vim-plugins/markdown-preview-nvim"}
-, "mastodon-bot"
-, "mathjax"
-, "meat"
-, "@mermaid-js/mermaid-cli"
-, "mocha"
-, "multi-file-swagger"
-, "musescore-downloader"
-, "neovim"
-, "nijs"
-, "node-gyp"
-, "node-gyp-build"
-, "node-inspector"
-, "node-pre-gyp"
-, "node-red"
-, "node2nix"
-, "nodemon"
-, "np"
-, "npm"
-, "npm-check-updates"
-, "npm-merge-driver"
-, {"npm2nix": "git://github.com/NixOS/npm2nix.git#5.12.0"}
-, "nrm"
-, "ocaml-language-server"
-, "parcel-bundler"
-, "parsoid"
-, "patch-package"
-, "peerflix"
-, "peerflix-server"
-, "pkg"
-, "pm2"
-, "pnpm"
-, "poor-mans-t-sql-formatter-cli"
-, "postcss"
-, "postcss-cli"
-, "prettier"
-, "prettier-plugin-toml"
-, "prisma"
-, "@prisma/language-server"
-, "pscid"
-, "pulp"
-, "purescript-language-server"
-, "purescript-psa"
-, "purty"
-, "pxder"
-, "pyright"
-, "quicktype"
-, "react-native-cli"
-, "react-static"
-, "react-tools"
-, "readability-cli"
-, "redoc-cli"
-, "remod-cli"
-, "reveal.js"
-, "reveal-md"
-, "rimraf"
-, "rollup"
-, { "rust-analyzer-build-deps": "../../misc/vscode-extensions/rust-analyzer/build-deps" }
-, "rtlcss"
-, "s3http"
-, "sass"
-, "semver"
-, "serve"
-, "serverless"
-, "shout"
-, "sloc"
-, "smartdc"
-, "snyk"
-, "socket.io"
-, "speed-test"
-, "sql-formatter"
-, "ssb-server"
-, "stackdriver-statsd-backend"
-, "stf"
-, "stylelint"
-, "surge"
-, "svelte-check"
-, "svelte-language-server"
-, "svgo"
-, "swagger"
-, "tailwindcss"
-, {"tedicross": "git+https://github.com/TediCross/TediCross.git#v0.8.7"}
-, "teck-programmer"
-, "tern"
-, "terser"
-, "textlint"
-, "textlint-plugin-latex"
-, "textlint-rule-abbr-within-parentheses"
-, "textlint-rule-alex"
-, "textlint-rule-common-misspellings"
-, "textlint-rule-diacritics"
-, "textlint-rule-en-max-word-count"
-, "textlint-rule-max-comma"
-, "textlint-rule-no-start-duplicated-conjunction"
-, "textlint-rule-period-in-list-item"
-, "textlint-rule-stop-words"
-, "textlint-rule-terminology"
-, "textlint-rule-unexpanded-acronym"
-, "textlint-rule-write-good"
-, "thelounge"
-, "thelounge-plugin-closepms"
-, "thelounge-plugin-giphy"
-, "thelounge-plugin-shortcuts"
-, "thelounge-theme-abyss"
-, "thelounge-theme-amoled"
-, "thelounge-theme-amoled-sourcecodepro"
-, "thelounge-theme-bdefault"
-, "thelounge-theme-bmorning"
-, "thelounge-theme-chord"
-, "thelounge-theme-classic"
-, "thelounge-theme-common"
-, "thelounge-theme-crypto"
-, "thelounge-theme-discordapp"
-, "thelounge-theme-dracula"
-, "thelounge-theme-dracula-official"
-, "thelounge-theme-flat-blue"
-, "thelounge-theme-flat-dark"
-, "thelounge-theme-gruvbox"
-, "thelounge-theme-hexified"
-, "thelounge-theme-ion"
-, "thelounge-theme-light"
-, "thelounge-theme-midnight"
-, "thelounge-theme-mininapse"
-, "thelounge-theme-monokai-console"
-, "thelounge-theme-mortified"
-, "thelounge-theme-neuron-fork"
-, "thelounge-theme-new-morning"
-, "thelounge-theme-new-morning-compact"
-, "thelounge-theme-nologo"
-, "thelounge-theme-nord"
-, "thelounge-theme-onedark"
-, "thelounge-theme-purplenight"
-, "thelounge-theme-scoutlink"
-, "thelounge-theme-seraphimrp"
-, "thelounge-theme-solarized"
-, "thelounge-theme-solarized-fork-monospace"
-, "thelounge-theme-zenburn"
-, "thelounge-theme-zenburn-monospace"
-, "thelounge-theme-zenburn-sourcecodepro"
-, "three"
-, "tiddlywiki"
-, "titanium"
-, "triton"
-, "tsun"
-, "ttf2eot"
-, "typescript"
-, "typescript-language-server"
-, "uglify-js"
-, "undollar"
-, "ungit"
-, "unified-language-server"
-, "vega-cli"
-, "vega-lite"
-, "vercel"
-, "vim-language-server"
-, "vls"
-, "vscode-css-languageserver-bin"
-, "vscode-html-languageserver-bin"
-, "vscode-json-languageserver"
-, "vscode-json-languageserver-bin"
-, "vscode-langservers-extracted"
-, { "vscode-lldb-build-deps": "../../misc/vscode-extensions/vscode-lldb/build-deps" }
-, "vue-cli"
-, "vue-language-server"
-, "wavedrom-cli"
-, "web-ext"
-, "webpack"
-, "webpack-cli"
-, "webpack-dev-server"
-, "copy-webpack-plugin"
-, "webtorrent-cli"
-, "wring"
-, "write-good"
-, "yaml-language-server"
-, "yalc"
-, "yarn"
-, "yo"
-, "zx"
+  "@angular/cli",
+  "@antfu/ni",
+  "@antora/cli",
+  "@antora/site-generator-default",
+  "@astrojs/language-server",
+  "@bitwarden/cli",
+  "@commitlint/cli",
+  "@commitlint/config-conventional",
+  "@hyperspace/cli",
+  "@medable/mdctl-cli",
+  "@nerdwallet/shepherd",
+  "@nestjs/cli",
+  "@squoosh/cli",
+  "@tailwindcss/language-server",
+  "@uppy/companion",
+  "@vue/cli",
+  "@webassemblyjs/cli",
+  "@webassemblyjs/repl",
+  "@webassemblyjs/wasm-strip",
+  "@webassemblyjs/wasm-text-gen",
+  "@webassemblyjs/wast-refmt",
+  "@fsouza/prettierd",
+  "alex",
+  "alloy",
+  "antennas",
+  "asar",
+  "audiosprite",
+  "autoprefixer",
+  "aws-azure-login",
+  "awesome-lint",
+  "balanceofsatoshis",
+  "bash-language-server",
+  "beancount-langserver",
+  "bower",
+  "bower2nix",
+  "browserify",
+  "browser-sync",
+  "btc-rpc-explorer",
+  "castnow",
+  "carbon-now-cli",
+  "cdk8s-cli",
+  "cdktf-cli",
+  "clean-css-cli",
+  "clipboard-cli",
+  "clubhouse-cli",
+  "coc-clangd",
+  "coc-cmake",
+  "coc-css",
+  "coc-diagnostic",
+  "coc-emmet",
+  "coc-eslint",
+  "coc-explorer",
+  "coc-git",
+  "coc-go",
+  "coc-highlight",
+  "coc-html",
+  "coc-imselect",
+  "coc-java",
+  "coc-jest",
+  "coc-json",
+  "coc-lists",
+  "coc-markdownlint",
+  "coc-metals",
+  "coc-pairs",
+  "coc-prettier",
+  "coc-pyright",
+  "coc-python",
+  "coc-r-lsp",
+  "coc-rls",
+  "coc-rust-analyzer",
+  "coc-smartf",
+  "coc-snippets",
+  "coc-solargraph",
+  "coc-stylelint",
+  "coc-tabnine",
+  "coc-texlab",
+  "coc-tslint",
+  "coc-tslint-plugin",
+  "coc-tsserver",
+  "coc-ultisnips",
+  "coc-vetur",
+  "coc-vimlsp",
+  "coc-vimtex",
+  "coc-wxml",
+  "coc-yaml",
+  "coc-yank",
+  "code-theme-converter",
+  "coffee-script",
+  "coinmon",
+  "concurrently",
+  "configurable-http-proxy",
+  "conventional-changelog-cli",
+  "cordova",
+  "cpy-cli",
+  "create-cycle-app",
+  "create-react-app",
+  "create-react-native-app",
+  "cspell",
+  "csslint",
+  "dat",
+  "degit",
+  {
+    "deltachat-desktop": "../../applications/networking/instant-messengers/deltachat-desktop"
+  },
+  "dhcp",
+  "diagnostic-languageserver",
+  "dockerfile-language-server-nodejs",
+  "elasticdump",
+  "@electron-forge/cli",
+  "elm-oracle",
+  "emoj",
+  "emojione",
+  { "epgstation": "../../applications/video/epgstation" },
+  "escape-string-regexp",
+  "eslint",
+  "eslint_d",
+  "esy",
+  "expo-cli",
+  "fast-cli",
+  "fauna-shell",
+  "firebase-tools",
+  "fixjson",
+  "fkill-cli",
+  "fleek-cli",
+  "flood",
+  "forever",
+  "fx",
+  "ganache-cli",
+  "gatsby-cli",
+  "generator-code",
+  "get-graphql-schema",
+  "git-run",
+  "git-ssb",
+  "git-standup",
+  "@gitbeaker/cli",
+  "gitmoji-cli",
+  "glob",
+  "gramma",
+  "graphql-cli",
+  "graphqurl",
+  "grunt-cli",
+  "makam",
+  "meshcommander",
+  "gqlint",
+  "gtop",
+  "gulp",
+  "gulp-cli",
+  "he",
+  "html-minifier",
+  "htmlhint",
+  "http-server",
+  "hsd",
+  "hs-airdrop",
+  "hs-client",
+  "hueadm",
+  "hyperpotamus",
+  "ijavascript",
+  "inliner",
+  "imapnotify",
+  "indium",
+  "insect",
+  "intelephense",
+  "ionic",
+  { "iosevka": "https://github.com/be5invis/Iosevka/archive/v11.0.1.tar.gz" },
+  "jake",
+  "javascript-typescript-langserver",
+  "joplin",
+  "js-beautify",
+  "js-yaml",
+  "jsdoc",
+  "jshint",
+  "json",
+  "json-diff",
+  "json-refs",
+  "json-server",
+  "jsonlint",
+  "jsonplaceholder",
+  "kaput-cli",
+  "katex",
+  "karma",
+  "keyoxide",
+  "lcov-result-merger",
+  "leetcode-cli",
+  "vsc-leetcode-cli",
+  "lerna",
+  "less",
+  "less-plugin-clean-css",
+  "live-server",
+  "livedown",
+  "lodash",
+  { "lumo-build-deps": "../interpreters/clojurescript/lumo" },
+  "lua-fmt",
+  "madoko",
+  "manta",
+  "markdownlint-cli",
+  "markdownlint-cli2",
+  "markdown-link-check",
+  { "markdown-preview-nvim": "../../misc/vim-plugins/markdown-preview-nvim" },
+  "mastodon-bot",
+  "mathjax",
+  "meat",
+  "@mermaid-js/mermaid-cli",
+  "mocha",
+  "multi-file-swagger",
+  "musescore-downloader",
+  "neovim",
+  "nijs",
+  "node-gyp",
+  "node-gyp-build",
+  "node-inspector",
+  "node-pre-gyp",
+  "node-red",
+  "node2nix",
+  "nodemon",
+  "np",
+  "npm",
+  "npm-check-updates",
+  "npm-merge-driver",
+  { "npm2nix": "git://github.com/NixOS/npm2nix.git#5.12.0" },
+  "nrm",
+  "ocaml-language-server",
+  "parcel-bundler",
+  "parsoid",
+  "patch-package",
+  "peerflix",
+  "peerflix-server",
+  "pkg",
+  "pm2",
+  "pnpm",
+  "poor-mans-t-sql-formatter-cli",
+  "postcss",
+  "postcss-cli",
+  "prettier",
+  "prettier-plugin-toml",
+  "prisma",
+  "@prisma/language-server",
+  "pscid",
+  "pulp",
+  "purescript-language-server",
+  "purescript-psa",
+  "purty",
+  "pxder",
+  "pyright",
+  "quicktype",
+  "react-native-cli",
+  "react-static",
+  "react-tools",
+  "readability-cli",
+  "redoc-cli",
+  "remod-cli",
+  "reveal.js",
+  "reveal-md",
+  "rimraf",
+  "rollup",
+  {
+    "rust-analyzer-build-deps": "../../misc/vscode-extensions/rust-analyzer/build-deps"
+  },
+  "rtlcss",
+  "s3http",
+  "sass",
+  "semver",
+  "serve",
+  "serverless",
+  "shout",
+  "sloc",
+  "smartdc",
+  "snyk",
+  "socket.io",
+  "speed-test",
+  "sql-formatter",
+  "ssb-server",
+  "stackdriver-statsd-backend",
+  "stf",
+  "stylelint",
+  "surge",
+  "svelte-check",
+  "svelte-language-server",
+  "svgo",
+  "swagger",
+  "tailwindcss",
+  { "tedicross": "git+https://github.com/TediCross/TediCross.git#v0.8.7" },
+  "teck-programmer",
+  "tern",
+  "terser",
+  "textlint",
+  "textlint-plugin-latex",
+  "textlint-rule-abbr-within-parentheses",
+  "textlint-rule-alex",
+  "textlint-rule-common-misspellings",
+  "textlint-rule-diacritics",
+  "textlint-rule-en-max-word-count",
+  "textlint-rule-max-comma",
+  "textlint-rule-no-start-duplicated-conjunction",
+  "textlint-rule-period-in-list-item",
+  "textlint-rule-stop-words",
+  "textlint-rule-terminology",
+  "textlint-rule-unexpanded-acronym",
+  "textlint-rule-write-good",
+  "thelounge",
+  "thelounge-plugin-closepms",
+  "thelounge-plugin-giphy",
+  "thelounge-plugin-shortcuts",
+  "thelounge-theme-abyss",
+  "thelounge-theme-amoled",
+  "thelounge-theme-amoled-sourcecodepro",
+  "thelounge-theme-bdefault",
+  "thelounge-theme-bmorning",
+  "thelounge-theme-chord",
+  "thelounge-theme-classic",
+  "thelounge-theme-common",
+  "thelounge-theme-crypto",
+  "thelounge-theme-discordapp",
+  "thelounge-theme-dracula",
+  "thelounge-theme-dracula-official",
+  "thelounge-theme-flat-blue",
+  "thelounge-theme-flat-dark",
+  "thelounge-theme-gruvbox",
+  "thelounge-theme-hexified",
+  "thelounge-theme-ion",
+  "thelounge-theme-light",
+  "thelounge-theme-midnight",
+  "thelounge-theme-mininapse",
+  "thelounge-theme-monokai-console",
+  "thelounge-theme-mortified",
+  "thelounge-theme-neuron-fork",
+  "thelounge-theme-new-morning",
+  "thelounge-theme-new-morning-compact",
+  "thelounge-theme-nologo",
+  "thelounge-theme-nord",
+  "thelounge-theme-onedark",
+  "thelounge-theme-purplenight",
+  "thelounge-theme-scoutlink",
+  "thelounge-theme-seraphimrp",
+  "thelounge-theme-solarized",
+  "thelounge-theme-solarized-fork-monospace",
+  "thelounge-theme-zenburn",
+  "thelounge-theme-zenburn-monospace",
+  "thelounge-theme-zenburn-sourcecodepro",
+  "three",
+  "tiddlywiki",
+  "titanium",
+  "triton",
+  "tsun",
+  "ttf2eot",
+  "typescript",
+  "typescript-language-server",
+  "uglify-js",
+  "undollar",
+  "ungit",
+  "unified-language-server",
+  "vega-cli",
+  "vega-lite",
+  "vercel",
+  "vim-language-server",
+  "vls",
+  "vscode-css-languageserver-bin",
+  "vscode-html-languageserver-bin",
+  "vscode-json-languageserver",
+  "vscode-json-languageserver-bin",
+  "vscode-langservers-extracted",
+  {
+    "vscode-lldb-build-deps": "../../misc/vscode-extensions/vscode-lldb/build-deps"
+  },
+  "vue-cli",
+  "vue-language-server",
+  "wavedrom-cli",
+  "web-ext",
+  "webpack",
+  "webpack-cli",
+  "webpack-dev-server",
+  "copy-webpack-plugin",
+  "webtorrent-cli",
+  "wring",
+  "write-good",
+  "yaml-language-server",
+  "yalc",
+  "yarn",
+  "yo",
+  "zx"
 ]
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7f466073b098..5335f17105f7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17,6 +17,10 @@ with pkgs;
   # just the plain stdenv.
   stdenv_32bit = lowPrio (if stdenv.hostPlatform.is32bit then stdenv else multiStdenv);
 
+  inherit (nodePackages) prettierd;
+  inherit (nodePackages) nest;
+  inherit (nodePackages) tailwindcss-language-server;
+
   stdenvNoCC = stdenv.override (
     { cc = null; hasCC = false; }
 
@@ -12222,10 +12226,9 @@ with pkgs;
     # If we are cross-compiling GNAT, we may as well go the same
     # route (especially as gnatboot can't cross-compile).
     gnatboot =
-      if stdenv.hostPlatform == stdenv.targetPlatform
-         && stdenv.buildPlatform == stdenv.hostPlatform
-      then buildPackages.gnatboot
-      else buildPackages.gnat6;
+    if stdenv.hostPlatform == stdenv.targetPlatform && stdenv.buildPlatform == stdenv.hostPlatform
+    then buildPackages.gnatboot
+    else buildPackages.gnat6;
   });
 
   gnat9 = wrapCC (gcc9.cc.override {
@@ -12238,10 +12241,10 @@ with pkgs;
     # should be done with a (native) compiler of the same version.
     # If we are cross-compiling GNAT, we may as well do the same.
     gnatboot =
-      if stdenv.hostPlatform == stdenv.targetPlatform
-         && stdenv.buildPlatform == stdenv.hostPlatform
-      then buildPackages.gnat6
-      else buildPackages.gnat9;
+    if stdenv.hostPlatform == stdenv.targetPlatform
+    && stdenv.buildPlatform == stdenv.hostPlatform
+    then buildPackages.gnat6
+    else buildPackages.gnat9;
   });
 
   gnat10 = wrapCC (gcc10.cc.override {
@@ -12255,7 +12258,7 @@ with pkgs;
     # If we are cross-compiling GNAT, we may as well do the same.
     gnatboot =
       if stdenv.hostPlatform == stdenv.targetPlatform
-         && stdenv.buildPlatform == stdenv.hostPlatform
+      && stdenv.buildPlatform == stdenv.hostPlatform
       then buildPackages.gnat6
       else buildPackages.gnat10;
   });
@@ -12271,7 +12274,7 @@ with pkgs;
     # If we are cross-compiling GNAT, we may as well do the same.
     gnatboot =
       if stdenv.hostPlatform == stdenv.targetPlatform
-         && stdenv.buildPlatform == stdenv.hostPlatform
+      && stdenv.buildPlatform == stdenv.hostPlatform
       then buildPackages.gnat6
       else buildPackages.gnat11;
   });
@@ -19729,8 +19732,8 @@ with pkgs;
       owner = "facebook";
       repo = pname;
       rev = "v${version}";
-     sha256 = "sha256-SsDqhjdCdtIGNlsMj5kfiuS3zSGwcxi4KV71d95h7yk=";
-   };
+      sha256 = "sha256-SsDqhjdCdtIGNlsMj5kfiuS3zSGwcxi4KV71d95h7yk=";
+    };
   });
 
   rotate-backups = callPackage ../tools/backup/rotate-backups { };
@@ -32508,7 +32511,7 @@ with pkgs;
   geogebra = callPackage ../applications/science/math/geogebra { };
   geogebra6 = callPackage ../applications/science/math/geogebra/geogebra6.nix {
     electron = electron_14;
-   };
+  };
 
   maxima = callPackage ../applications/science/math/maxima {
     lisp-compiler = sbcl;
