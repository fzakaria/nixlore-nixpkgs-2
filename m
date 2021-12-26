From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] funkwhale: 1.2.1 -> 1.2.2
Date: Sun, 26 Dec 2021 00:33:15 +0000
Message-ID: <152160.patch.1bddc1d80050@nixpkgs.nixlore.dev>
In-Reply-To: <152160@nixpkgs.nixlore.dev>
References: <152160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152160/commits/1bddc1d80050c3509e7e160b9eef285679b3e3cc
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://dev.funkwhale.audio/funkwhale/funkwhale/-/blob/1.2.2/CHANGELOG\#L13

Pins uvicorn to stay compatible with the asgiref pin, that is still
unresolved.
---
 pkgs/servers/web-apps/funkwhale/default.nix  | 10 +++
 pkgs/servers/web-apps/funkwhale/package.json | 94 ++++++++++----------
 pkgs/servers/web-apps/funkwhale/pin.json     |  6 +-
 3 files changed, 60 insertions(+), 50 deletions(-)

diff --git a/pkgs/servers/web-apps/funkwhale/default.nix b/pkgs/servers/web-apps/funkwhale/default.nix
index 4ab9c285e1e1..6b32933f74b1 100644
--- a/pkgs/servers/web-apps/funkwhale/default.nix
+++ b/pkgs/servers/web-apps/funkwhale/default.nix
@@ -37,6 +37,16 @@ let
         };
       });
 
+      uvicorn = super.uvicorn.overridePythonAttrs (oldAttrs: rec {
+        version = "0.14.0";
+        src = fetchFromGitHub {
+          owner = "encode";
+          repo = "uvicorn";
+          rev = version;
+          sha256 = "164x92k3rs47ihkmwq5av396576dxp4rzv6557pwgc1ign2ikqy1";
+        };
+      });
+
       django = super.django_3;
 
       django-oauth-toolkit = super.django-oauth-toolkit.overridePythonAttrs (oldAttrs: rec {
diff --git a/pkgs/servers/web-apps/funkwhale/package.json b/pkgs/servers/web-apps/funkwhale/package.json
index 8fa78a2f9dd8..f70323167726 100644
--- a/pkgs/servers/web-apps/funkwhale/package.json
+++ b/pkgs/servers/web-apps/funkwhale/package.json
@@ -15,60 +15,60 @@
     "postinstall": "yarn run fix-fomantic-css"
   },
   "dependencies": {
-    "axios": "^0.21.1",
-    "axios-auth-refresh": "^2.2.6",
-    "core-js": "^3.6.4",
-    "diff": "^4.0.1",
+    "axios": "0.21.4",
+    "axios-auth-refresh": "2.2.8",
+    "core-js": "3.6.5",
+    "diff": "4.0.2",
     "django-channels": "1.1.6",
-    "focus-trap": "^5.1.0",
-    "fomantic-ui-css": "^2.8.3",
-    "howler": "^2.2.1",
-    "js-logger": "^1.4.1",
-    "lodash": "^4.17.21",
-    "moment": "^2.22.2",
-    "qs": "^6.7.0",
-    "register-service-worker": "^1.6.2",
-    "sanitize-html": "^2.3.3",
-    "sass": "^1.26.5",
-    "showdown": "^1.8.6",
-    "text-clipper": "^1.3.0",
-    "vue": "^2.6.10",
-    "vue-gettext": "^2.1.0",
-    "vue-lazyload": "^1.2.6",
-    "vue-plyr": "^5.0.4",
-    "vue-router": "^3.0.1",
-    "vue-upload-component": "^2.8.11",
-    "vuedraggable": "^2.16.0",
-    "vuex": "^3.0.1",
-    "vuex-persistedstate": "^2.5.4",
-    "vuex-router-sync": "^5.0.0"
+    "focus-trap": "5.1.0",
+    "fomantic-ui-css": "2.8.8",
+    "howler": "2.2.3",
+    "js-logger": "1.6.1",
+    "lodash": "4.17.21",
+    "moment": "2.22.2",
+    "qs": "6.7.3",
+    "register-service-worker": "1.7.2",
+    "sanitize-html": "2.3.3",
+    "sass": "1.26.11",
+    "showdown": "1.9.1",
+    "text-clipper": "1.3.0",
+    "vue": "2.6.14",
+    "vue-gettext": "2.1.12",
+    "vue-lazyload": "1.3.3",
+    "vue-plyr": "5.1.3",
+    "vue-router": "3.0.7",
+    "vue-upload-component": "2.8.22",
+    "vuedraggable": "2.24.3",
+    "vuex": "3.0.1",
+    "vuex-persistedstate": "2.7.1",
+    "vuex-router-sync": "5.0.0"
   },
   "devDependencies": {
-    "@babel/eslint-parser": "^7.13.14",
+    "@babel/eslint-parser": "~7.13.14",
     "@vue/cli-plugin-babel": "~4.2.2",
     "@vue/cli-plugin-pwa": "~4.2.2",
     "@vue/cli-plugin-unit-mocha": "~4.2.2",
     "@vue/cli-service": "~4.2.2",
-    "@vue/test-utils": "^1.0.0-beta.20",
-    "chai": "^4.1.2",
-    "easygettext": "^2.6.3",
-    "eslint": "^7.25.0",
-    "eslint-config-standard": "^16.0.2",
-    "eslint-plugin-html": "^4.0.5",
-    "eslint-plugin-import": "^2.22.1",
-    "eslint-plugin-node": "^11.1.0",
-    "eslint-plugin-promise": "^4.3.1",
-    "eslint-plugin-vue": "^7.9.0",
-    "glob-all": "^3.1.0",
-    "mocha": "^5.2.0",
-    "mocha-junit-reporter": "^2.0.0",
-    "moxios": "^0.4.0",
-    "preload-webpack-plugin": "^3.0.0-beta.4",
-    "purgecss-webpack-plugin": "^1.6.0",
-    "sass-loader": "^8.0.2",
-    "sinon": "^6.1.5",
-    "vue-template-compiler": "^2.5.17",
-    "webpack-bundle-size-analyzer": "^3.0.0"
+    "@vue/test-utils": "~1.0.0-beta.20",
+    "chai": "~4.1.2",
+    "easygettext": "~2.6.3",
+    "eslint": "~7.25.0",
+    "eslint-config-standard": "~16.0.2",
+    "eslint-plugin-html": "~4.0.5",
+    "eslint-plugin-import": "~2.22.1",
+    "eslint-plugin-node": "~11.1.0",
+    "eslint-plugin-promise": "~4.3.1",
+    "eslint-plugin-vue": "~7.9.0",
+    "glob-all": "~3.1.0",
+    "mocha": "~5.2.0",
+    "mocha-junit-reporter": "~2.0.0",
+    "moxios": "~0.4.0",
+    "preload-webpack-plugin": "~3.0.0-beta.4",
+    "purgecss-webpack-plugin": "~1.6.0",
+    "sass-loader": "~8.0.2",
+    "sinon": "~6.1.5",
+    "vue-template-compiler": "2.6.14",
+    "webpack-bundle-size-analyzer": "~3.0.0"
   },
   "eslintConfig": {
     "root": true,
diff --git a/pkgs/servers/web-apps/funkwhale/pin.json b/pkgs/servers/web-apps/funkwhale/pin.json
index 7481c1c0a3bf..c458d9856ee7 100644
--- a/pkgs/servers/web-apps/funkwhale/pin.json
+++ b/pkgs/servers/web-apps/funkwhale/pin.json
@@ -1,5 +1,5 @@
 {
-  "version": "1.2.1",
-  "repoSha256": "09h58y13a1kxv8ghprzvq5bszkxwh7dp95afvy3cv2xibb2z87vd",
-  "yarnOfflineCacheSha256": "0p5cnryvw3cjazldf08j52nrkabb0rfcq8zh2vffyhrs8py7q1kg"
+  "version": "1.2.2",
+  "repoSha256": "06k8izwx28mvjphpr7l8p8pwjg0x24ig2h4iyc84i9wnclclwpbz",
+  "yarnOfflineCacheSha256": "041my1gsq8nr6bavxa054qwr0n13prcz4yyrjchyiccnqkjfhf8z"
 }
