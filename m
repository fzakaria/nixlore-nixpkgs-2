From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lemmy: init lemmy-serverUnstable at 0.18.1-rc.10, init lemmy-uiUnstable at 0.18.1-rc.11
Date: Thu, 06 Jul 2023 08:40:52 +0000
Message-ID: <241858.patch.9ed8db876ba7@nixpkgs.nixlore.dev>
In-Reply-To: <241858@nixpkgs.nixlore.dev>
References: <241858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241858/commits/9ed8db876ba7a498c482f3c2fbf3353535235ee9
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/lemmy/default.nix       |  43 ++++++
 .../web-apps/lemmy/package-unstable.json      | 145 ++++++++++++++++++
 pkgs/servers/web-apps/lemmy/pin-unstable.json |   8 +
 pkgs/servers/web-apps/lemmy/server.nix        |  10 +-
 pkgs/servers/web-apps/lemmy/ui.nix            |   8 +-
 pkgs/servers/web-apps/lemmy/update.py         |  14 ++
 pkgs/top-level/all-packages.nix               |  13 +-
 7 files changed, 227 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/servers/web-apps/lemmy/default.nix
 create mode 100644 pkgs/servers/web-apps/lemmy/package-unstable.json
 create mode 100644 pkgs/servers/web-apps/lemmy/pin-unstable.json

diff --git a/pkgs/servers/web-apps/lemmy/default.nix b/pkgs/servers/web-apps/lemmy/default.nix
new file mode 100644
index 000000000000..0401f3d42321
--- /dev/null
+++ b/pkgs/servers/web-apps/lemmy/default.nix
@@ -0,0 +1,43 @@
+{ darwin, nodejs_18, lib, newScope }:
+
+lib.makeScope newScope (self:
+let
+  inherit (self) callPackage;
+in
+{
+  lemmy-server = callPackage
+    (import ./server.nix {
+      pin = ./pin.json;
+      # `cargo test` fails as `tokio::test` relies on the macros feature which wasn't specified in Cargo.toml
+      patches = [ ./tokio-macros.patch ];
+    })
+    {
+      inherit (darwin.apple_sdk.frameworks) Security;
+    };
+
+  lemmy-serverUnstable = callPackage
+    (import ./server.nix {
+      pin = ./pin-unstable.json;
+    })
+    {
+      inherit (darwin.apple_sdk.frameworks) Security;
+    };
+
+  lemmy-ui = callPackage
+    (import ./ui.nix {
+      pin = ./pin.json;
+      packageJSON = ./package.json;
+    })
+    {
+      nodejs = nodejs_18;
+    };
+
+  lemmy-uiUnstable = callPackage
+    (import ./ui.nix {
+      pin = ./pin-unstable.json;
+      packageJSON = ./package-unstable.json;
+    })
+    {
+      nodejs = nodejs_18;
+    };
+})
diff --git a/pkgs/servers/web-apps/lemmy/package-unstable.json b/pkgs/servers/web-apps/lemmy/package-unstable.json
new file mode 100644
index 000000000000..1222f5bad475
--- /dev/null
+++ b/pkgs/servers/web-apps/lemmy/package-unstable.json
@@ -0,0 +1,145 @@
+{
+  "name": "lemmy-ui",
+  "version": "0.18.1-rc.11",
+  "description": "An isomorphic UI for lemmy",
+  "repository": "https://github.com/LemmyNet/lemmy-ui",
+  "license": "AGPL-3.0",
+  "author": "Dessalines <tyhou13@gmx.com>",
+  "scripts": {
+    "analyze": "webpack --mode=none",
+    "prebuild:dev": "yarn clean && node generate_translations.js",
+    "build:dev": "webpack --env COMMIT_HASH=$(git rev-parse --short HEAD) --mode=development",
+    "prebuild:prod": "yarn clean && node generate_translations.js",
+    "build:prod": "webpack --env COMMIT_HASH=$(git rev-parse --short HEAD) --mode=production",
+    "clean": "yarn run rimraf dist",
+    "dev": "yarn build:dev --watch",
+    "lint": "yarn translations:generate && tsc --noEmit && eslint --report-unused-disable-directives --ext .js,.ts,.tsx \"src/**\" && prettier --check \"src/**/*.{ts,tsx,js,css,scss}\"",
+    "prepare": "husky install",
+    "themes:build": "sass src/assets/css/themes/:src/assets/css/themes",
+    "themes:watch": "sass --watch src/assets/css/themes/:src/assets/css/themes",
+    "translations:generate": "node generate_translations.js",
+    "translations:init": "git submodule init && yarn translations:update",
+    "translations:update": "git submodule update --remote --recursive"
+  },
+  "lint-staged": {
+    "*.{ts,tsx,js}": [
+      "prettier --write",
+      "eslint --fix"
+    ],
+    "*.{css, scss}": [
+      "prettier --write"
+    ],
+    "package.json": [
+      "sortpack"
+    ]
+  },
+  "dependencies": {
+    "@babel/plugin-proposal-decorators": "^7.21.0",
+    "@babel/plugin-transform-runtime": "^7.21.4",
+    "@babel/plugin-transform-typescript": "^7.21.3",
+    "@babel/preset-env": "7.21.5",
+    "@babel/preset-typescript": "^7.21.5",
+    "@babel/runtime": "^7.21.5",
+    "@emoji-mart/data": "^1.1.0",
+    "autosize": "^6.0.1",
+    "babel-loader": "^9.1.2",
+    "babel-plugin-inferno": "^6.6.0",
+    "bootstrap": "^5.2.3",
+    "check-password-strength": "^2.0.7",
+    "classnames": "^2.3.1",
+    "clean-webpack-plugin": "^4.0.0",
+    "cookie": "^0.5.0",
+    "copy-webpack-plugin": "^11.0.0",
+    "cross-fetch": "^3.1.5",
+    "css-loader": "^6.7.3",
+    "date-fns": "^2.30.0",
+    "emoji-mart": "^5.4.0",
+    "emoji-short-name": "^2.0.0",
+    "express": "~4.18.2",
+    "history": "^5.3.0",
+    "html-to-text": "^9.0.5",
+    "i18next": "^22.4.15",
+    "inferno": "^8.1.1",
+    "inferno-create-element": "^8.1.1",
+    "inferno-helmet": "^5.2.1",
+    "inferno-hydrate": "^8.1.1",
+    "inferno-i18next-dess": "0.0.2",
+    "inferno-router": "^8.1.1",
+    "inferno-server": "^8.1.1",
+    "jwt-decode": "^3.1.2",
+    "lemmy-js-client": "0.18.0-rc.2",
+    "lodash.isequal": "^4.5.0",
+    "lodash.merge": "^4.6.2",
+    "markdown-it": "^13.0.1",
+    "markdown-it-container": "^3.0.0",
+    "markdown-it-emoji": "^2.0.2",
+    "markdown-it-footnote": "^3.0.3",
+    "markdown-it-html5-embed": "^1.0.0",
+    "markdown-it-ruby": "^0.1.1",
+    "markdown-it-sub": "^1.0.0",
+    "markdown-it-sup": "^1.0.0",
+    "mini-css-extract-plugin": "^2.7.5",
+    "register-service-worker": "^1.7.2",
+    "run-node-webpack-plugin": "^1.3.0",
+    "sanitize-html": "^2.10.0",
+    "sass": "^1.62.1",
+    "sass-loader": "^13.2.2",
+    "serialize-javascript": "^6.0.1",
+    "service-worker-webpack": "^1.0.0",
+    "sharp": "^0.32.1",
+    "tippy.js": "^6.3.7",
+    "toastify-js": "^1.12.0",
+    "tributejs": "^5.1.3",
+    "webpack": "5.82.1",
+    "webpack-cli": "^5.1.1",
+    "webpack-node-externals": "^3.0.0"
+  },
+  "devDependencies": {
+    "@babel/core": "^7.21.8",
+    "@types/autosize": "^4.0.0",
+    "@types/bootstrap": "^5.2.6",
+    "@types/cookie": "^0.5.1",
+    "@types/express": "^4.17.17",
+    "@types/html-to-text": "^9.0.0",
+    "@types/lodash.isequal": "^4.5.6",
+    "@types/markdown-it": "^12.2.3",
+    "@types/markdown-it-container": "^2.0.5",
+    "@types/node": "^20.1.2",
+    "@types/path-browserify": "^1.0.0",
+    "@types/sanitize-html": "^2.9.0",
+    "@types/serialize-javascript": "^5.0.1",
+    "@types/toastify-js": "^1.11.1",
+    "@typescript-eslint/eslint-plugin": "^5.59.5",
+    "@typescript-eslint/parser": "^5.59.5",
+    "eslint": "^8.40.0",
+    "eslint-plugin-inferno": "^7.32.2",
+    "eslint-plugin-jsx-a11y": "^6.7.1",
+    "eslint-plugin-prettier": "^4.2.1",
+    "husky": "^8.0.3",
+    "import-sort-style-module": "^6.0.0",
+    "lint-staged": "^13.2.2",
+    "prettier": "^2.8.8",
+    "prettier-plugin-import-sort": "^0.0.7",
+    "prettier-plugin-organize-imports": "^3.2.2",
+    "prettier-plugin-packagejson": "^2.4.3",
+    "rimraf": "^5.0.0",
+    "sortpack": "^2.3.4",
+    "style-loader": "^3.3.2",
+    "terser": "^5.17.3",
+    "typescript": "^5.0.4",
+    "typescript-language-server": "^3.3.2",
+    "webpack-bundle-analyzer": "^4.9.0",
+    "webpack-dev-server": "4.15.0"
+  },
+  "packageManager": "yarn@1.22.19",
+  "engines": {
+    "node": ">=8.9.0"
+  },
+  "engineStrict": true,
+  "importSort": {
+    ".js, .jsx, .ts, .tsx": {
+      "style": "module",
+      "parser": "typescript"
+    }
+  }
+}
diff --git a/pkgs/servers/web-apps/lemmy/pin-unstable.json b/pkgs/servers/web-apps/lemmy/pin-unstable.json
new file mode 100644
index 000000000000..340cff53cd89
--- /dev/null
+++ b/pkgs/servers/web-apps/lemmy/pin-unstable.json
@@ -0,0 +1,8 @@
+{
+  "serverVersion": "0.18.1-rc.10",
+  "uiVersion": "0.18.1-rc.11",
+  "serverSha256": "sha256-PKLS9QngdRDnmtpvffZ4/tvoLWYQR8hghujB++rkrag=",
+  "serverCargoSha256": "sha256-Z1KwTNchADS3BXnJiwryiLlqZ2/7Lki3T5MjVFGI9bM=",
+  "uiSha256": "sha256-vdXsg/LJk2vo76GmIUhI21uQyS6Zq3R08XdhvTpRVac=",
+  "uiYarnDepsSha256": "sha256-/T1PQ0XsGY82/RlLq94hJgv8Yx1bIf2gcklhgtPu1RM="
+}
diff --git a/pkgs/servers/web-apps/lemmy/server.nix b/pkgs/servers/web-apps/lemmy/server.nix
index 399512e578ee..92d91da7b931 100644
--- a/pkgs/servers/web-apps/lemmy/server.nix
+++ b/pkgs/servers/web-apps/lemmy/server.nix
@@ -1,3 +1,6 @@
+{ pin
+, patches ? [ ]
+}:
 { lib
 , stdenv
 , rustPlatform
@@ -11,7 +14,7 @@
 , nixosTests
 }:
 let
-  pinData = lib.importJSON ./pin.json;
+  pinData = lib.importJSON pin;
   version = pinData.serverVersion;
 in
 rustPlatform.buildRustPackage rec {
@@ -26,10 +29,7 @@ rustPlatform.buildRustPackage rec {
     fetchSubmodules = true;
   };
 
-  patches = [
-    # `cargo test` fails as `tokio::test` relies on the macros feature which wasn't specified in Cargo.toml
-    ./tokio-macros.patch
-  ];
+  inherit patches;
 
   preConfigure = ''
     echo 'pub const VERSION: &str = "${version}";' > crates/utils/src/version.rs
diff --git a/pkgs/servers/web-apps/lemmy/ui.nix b/pkgs/servers/web-apps/lemmy/ui.nix
index f3220960c513..49e123596b4c 100644
--- a/pkgs/servers/web-apps/lemmy/ui.nix
+++ b/pkgs/servers/web-apps/lemmy/ui.nix
@@ -1,3 +1,6 @@
+{ pin
+, packageJSON
+}:
 { lib
 , mkYarnPackage
 , libsass
@@ -12,7 +15,7 @@
 }:
 
 let
-  pinData = lib.importJSON ./pin.json;
+  pinData = lib.importJSON pin;
 
   pkgConfig = {
     node-sass = {
@@ -49,7 +52,8 @@ mkYarnPackage {
 
   extraBuildInputs = [ libsass ];
 
-  packageJSON = ./package.json;
+  inherit packageJSON;
+
   offlineCache = fetchYarnDeps {
     yarnLock = src + "/yarn.lock";
     sha256 = pinData.uiYarnDepsSha256;
diff --git a/pkgs/servers/web-apps/lemmy/update.py b/pkgs/servers/web-apps/lemmy/update.py
index 988e509cf755..3ef5c0a7bbdc 100755
--- a/pkgs/servers/web-apps/lemmy/update.py
+++ b/pkgs/servers/web-apps/lemmy/update.py
@@ -169,3 +169,17 @@ if __name__ == "__main__":
     pin = Pin(version, version, filename=os.path.join(SCRIPT_DIR, "pin.json"))
     make_server_pin(pin, "lemmy-server")
     make_ui_pin(pin, "package.json", "lemmy-ui")
+
+    # Create release candidate pin
+    #
+    # lemmy-server and lemmy-ui does not necessarily have the same release cadence
+    # for release candidates (currently lemmy-server is on rc9 while lemmy-ui is on rc10)
+    server_version = get_latest_tag(OWNER, SERVER_REPO)
+    ui_version = get_latest_tag(OWNER, UI_REPO)
+    pin = Pin(
+        server_version,
+        ui_version,
+        filename=os.path.join(SCRIPT_DIR, "pin-unstable.json"),
+    )
+    make_server_pin(pin, "lemmy-serverUnstable")
+    make_ui_pin(pin, "package-unstable.json", "lemmy-uiUnstable")
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e6fac932b641..40c7803bfb6a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26022,13 +26022,12 @@ with pkgs;
 
   leafnode = callPackage ../servers/news/leafnode { };
 
-  lemmy-server = callPackage ../servers/web-apps/lemmy/server.nix {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
-
-  lemmy-ui = callPackage ../servers/web-apps/lemmy/ui.nix {
-    nodejs = nodejs_18;
-  };
+  inherit (recurseIntoAttrs (callPackage ../servers/web-apps/lemmy { }))
+    lemmy-server
+    lemmy-serverUnstable
+    lemmy-ui
+    lemmy-uiUnstable
+    ;
 
   lightgbm = callPackage ../development/libraries/lightgbm { };
 
