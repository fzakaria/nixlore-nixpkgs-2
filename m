From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nodePackages: add inspected source provenance information
Date: Fri, 01 Jul 2022 21:31:37 +0000
Message-ID: <179845.patch.680cb3c6d9f6@nixpkgs.nixlore.dev>
In-Reply-To: <179845@nixpkgs.nixlore.dev>
References: <179845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179845/commits/680cb3c6d9f6bcb0810d84f8fceaf0e1cd35f752
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

generated with:

NIXPKGS_ALLOW_UNFREE=1 NIXPKGS_ALLOW_NONSOURCE=1 nix-build -E 'let pkgs = (import ./. {}); in pkgs.mkInspectedSrcTypesJSON (builtins.removeAttrs pkgs.nodePackages [ "@antora/cli" "coc-sumneko-lua" "eas-cli" "joplin" "thelounge-theme-midnight" ])'

skipping several packages which have dependencies archives that gnu tar
is unable to extract (also may need some tweaks to work around file
descriptor limits)
---
 pkgs/development/node-packages/default.nix    |   3 +-
 .../inspected-src-types.generated.json        | 228 ++++++++++++++++++
 2 files changed, 230 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/node-packages/inspected-src-types.generated.json

diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
index 506dc8a525ca..83857a846eb2 100644
--- a/pkgs/development/node-packages/default.nix
+++ b/pkgs/development/node-packages/default.nix
@@ -1,4 +1,4 @@
-{ config, pkgs, lib, nodejs, stdenv }:
+{ config, pkgs, lib, nodejs, stdenv, inspectedSrcTypesJSONExtension }:
 
 let
   inherit (lib) composeManyExtensions extends makeExtensible mapAttrs;
@@ -21,6 +21,7 @@ let
 
   extensions = composeManyExtensions [
     aliases
+    (inspectedSrcTypesJSONExtension ./inspected-src-types.generated.json)
     mainProgramOverrides
     (import ./overrides.nix { inherit pkgs nodejs; })
   ];
diff --git a/pkgs/development/node-packages/inspected-src-types.generated.json b/pkgs/development/node-packages/inspected-src-types.generated.json
new file mode 100644
index 000000000000..a41b73bf2583
--- /dev/null
+++ b/pkgs/development/node-packages/inspected-src-types.generated.json
@@ -0,0 +1,228 @@
+{
+  "@angular/cli": [
+    "binaryNativeCode"
+  ],
+  "@electron-forge/cli": [
+    "binaryNativeCode"
+  ],
+  "@shopify/cli": [
+    "binaryNativeCode"
+  ],
+  "@tailwindcss/aspect-ratio": [
+    "binaryNativeCode"
+  ],
+  "@tailwindcss/forms": [
+    "binaryNativeCode"
+  ],
+  "@tailwindcss/language-server": [
+    "binaryNativeCode"
+  ],
+  "@tailwindcss/line-clamp": [
+    "binaryNativeCode"
+  ],
+  "@tailwindcss/typography": [
+    "binaryNativeCode"
+  ],
+  "@uppy/companion": [
+    "binaryNativeCode"
+  ],
+  "@vue/cli": [
+    "binaryNativeCode"
+  ],
+  "@withgraphite/graphite-cli": [
+    "binaryNativeCode"
+  ],
+  "@zwave-js/server": [
+    "binaryNativeCode"
+  ],
+  "aws-cdk": [
+    "binaryNativeCode"
+  ],
+  "browser-sync": [
+    "binaryNativeCode"
+  ],
+  "cdktf-cli": [
+    "binaryNativeCode"
+  ],
+  "clipboard-cli": [
+    "binaryNativeCode"
+  ],
+  "coc-explorer": [
+    "binaryNativeCode"
+  ],
+  "coc-java": [
+    "binaryBytecode",
+    "binaryNativeCode"
+  ],
+  "coc-metals": [
+    "binaryNativeCode"
+  ],
+  "coc-pyright": [
+    "binaryNativeCode"
+  ],
+  "diff2html-cli": [
+    "binaryNativeCode"
+  ],
+  "emoj": [
+    "binaryNativeCode"
+  ],
+  "esy": [
+    "binaryNativeCode"
+  ],
+  "expo-cli": [
+    "binaryNativeCode"
+  ],
+  "fast-cli": [
+    "binaryNativeCode"
+  ],
+  "fkill-cli": [
+    "binaryNativeCode"
+  ],
+  "ganache": [
+    "binaryNativeCode"
+  ],
+  "gatsby-cli": [
+    "binaryNativeCode"
+  ],
+  "graphite-cli": [
+    "binaryNativeCode"
+  ],
+  "graphql-cli": [
+    "binaryNativeCode"
+  ],
+  "graphql-language-service-cli": [
+    "binaryNativeCode"
+  ],
+  "ijavascript": [
+    "binaryNativeCode"
+  ],
+  "insect": [
+    "binaryNativeCode"
+  ],
+  "jsonlint": [
+    "binaryBytecode"
+  ],
+  "keyoxide": [
+    "binaryNativeCode"
+  ],
+  "lerna": [
+    "binaryNativeCode"
+  ],
+  "livedown": [
+    "binaryNativeCode"
+  ],
+  "makam": [
+    "binaryNativeCode"
+  ],
+  "mastodon-bot": [
+    "binaryNativeCode"
+  ],
+  "meshcommander": [
+    "binaryNativeCode"
+  ],
+  "mocha": [
+    "binaryNativeCode"
+  ],
+  "node-red": [
+    "binaryNativeCode"
+  ],
+  "nodemon": [
+    "binaryNativeCode"
+  ],
+  "orval": [
+    "binaryNativeCode"
+  ],
+  "parcel": [
+    "binaryNativeCode"
+  ],
+  "parcel-bundler": [
+    "binaryNativeCode"
+  ],
+  "peerflix-server": [
+    "binaryNativeCode"
+  ],
+  "pgrok-build-deps-../../tools/networking/pgrok/build-deps": [
+    "binaryNativeCode"
+  ],
+  "pkg": [
+    "binaryNativeCode"
+  ],
+  "pm2": [
+    "binaryNativeCode"
+  ],
+  "pnpm": [
+    "binaryNativeCode"
+  ],
+  "postcss-cli": [
+    "binaryNativeCode"
+  ],
+  "purty": [
+    "binaryNativeCode"
+  ],
+  "pyright": [
+    "binaryNativeCode"
+  ],
+  "rollup": [
+    "binaryNativeCode"
+  ],
+  "sass": [
+    "binaryNativeCode"
+  ],
+  "serve": [
+    "binaryNativeCode"
+  ],
+  "serverless": [
+    "binaryNativeCode"
+  ],
+  "socket.io": [
+    "binaryNativeCode"
+  ],
+  "svelte-check": [
+    "binaryNativeCode"
+  ],
+  "svelte-language-server": [
+    "binaryNativeCode"
+  ],
+  "tailwindcss": [
+    "binaryNativeCode"
+  ],
+  "teck-programmer": [
+    "binaryNativeCode"
+  ],
+  "textlint-rule-alex": [
+    "binaryNativeCode"
+  ],
+  "thelounge-plugin-closepms": [
+    "binaryNativeCode"
+  ],
+  "thelounge-plugin-giphy": [
+    "binaryNativeCode"
+  ],
+  "thelounge-theme-flat-blue": [
+    "binaryNativeCode"
+  ],
+  "thelounge-theme-flat-dark": [
+    "binaryNativeCode"
+  ],
+  "uppy-companion": [
+    "binaryNativeCode"
+  ],
+  "vercel": [
+    "binaryNativeCode"
+  ],
+  "vue-cli": [
+    "binaryNativeCode"
+  ],
+  "wavedrom-cli": [
+    "binaryNativeCode"
+  ],
+  "webpack-dev-server": [
+    "binaryNativeCode"
+  ],
+  "webtorrent-cli": [
+    "binaryNativeCode"
+  ],
+  "wrangler": [
+    "binaryNativeCode"
+  ]
+}
