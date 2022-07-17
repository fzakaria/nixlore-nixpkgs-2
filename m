From: "Ankit Pandey" <pandeyan@grinnell.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Also add package.json
Date: Sun, 17 Jul 2022 00:16:03 +0000
Message-ID: <181780.patch.2eaeded34e9f@nixpkgs.nixlore.dev>
In-Reply-To: <181780@nixpkgs.nixlore.dev>
References: <181780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181780/commits/2eaeded34e9fd7eecc5b54d51ef55b9b3ddd3248
X-GitHub-Login: anpandey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg is complaining with this message:

  This PR does not cleanly list package outputs after merging.

Maybe we need to commit it as well?
---
 pkgs/servers/misc/navidrome/package.json | 91 ++++++++++++++++++++++++
 pkgs/servers/misc/navidrome/ui.nix       |  1 +
 pkgs/servers/misc/navidrome/update.sh    |  2 +-
 3 files changed, 93 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/servers/misc/navidrome/package.json

diff --git a/pkgs/servers/misc/navidrome/package.json b/pkgs/servers/misc/navidrome/package.json
new file mode 100644
index 000000000000..27c254a9bdd2
--- /dev/null
+++ b/pkgs/servers/misc/navidrome/package.json
@@ -0,0 +1,91 @@
+{
+  "name": "navidrome-ui",
+  "version": "0.1.0",
+  "private": true,
+  "dependencies": {
+    "@material-ui/core": "^4.11.4",
+    "@material-ui/icons": "^4.11.2",
+    "@material-ui/lab": "^4.0.0-alpha.58",
+    "@material-ui/styles": "^4.11.4",
+    "blueimp-md5": "^2.19.0",
+    "clsx": "^1.1.1",
+    "connected-react-router": "^6.9.1",
+    "deepmerge": "^4.2.2",
+    "history": "^4.10.1",
+    "inflection": "^1.13.1",
+    "jwt-decode": "^3.1.2",
+    "lodash.pick": "^4.4.0",
+    "lodash.throttle": "^4.1.1",
+    "prop-types": "^15.7.2",
+    "ra-data-json-server": "^3.18.3",
+    "ra-i18n-polyglot": "^3.18.3",
+    "react": "^17.0.2",
+    "react-admin": "^3.18.3",
+    "react-dnd": "^14.0.4",
+    "react-dnd-html5-backend": "^14.0.2",
+    "react-dom": "^17.0.2",
+    "react-drag-listview": "^0.1.8",
+    "react-ga": "^3.3.0",
+    "react-hotkeys": "^2.0.0",
+    "react-icons": "^4.3.1",
+    "react-image-lightbox": "^5.1.4",
+    "react-jinke-music-player": "^4.24.2",
+    "react-measure": "^2.5.2",
+    "react-redux": "^7.2.5",
+    "react-router-dom": "^5.3.0",
+    "react-scripts": "^4.0.3",
+    "redux": "^4.1.1",
+    "redux-saga": "^1.1.3",
+    "uuid": "^8.3.2"
+  },
+  "devDependencies": {
+    "@testing-library/jest-dom": "^5.15.0",
+    "@testing-library/react": "^12.1.2",
+    "@testing-library/react-hooks": "^7.0.2",
+    "@testing-library/user-event": "^13.5.0",
+    "css-mediaquery": "^0.1.2",
+    "prettier": "2.4.1",
+    "ra-test": "^3.18.3",
+    "workbox-cli": "^6.3.0"
+  },
+  "scripts": {
+    "start": "react-scripts start",
+    "build": "react-scripts build",
+    "test": "react-scripts test",
+    "lint": "eslint --max-warnings 0 src/*.js src/**/*.js",
+    "prettier": "prettier --write src/*.js src/**/*.js",
+    "check-formatting": "prettier -c src/*.js src/**/*.js",
+    "update-workbox": "bin/update-workbox.sh"
+  },
+  "homepage": ".",
+  "proxy": "http://localhost:4633/",
+  "eslintConfig": {
+    "extends": [
+      "react-app",
+      "react-app/jest"
+    ],
+    "overrides": [
+      {
+        "files": [
+          "src/**/index.js",
+          "src/themes/*.js"
+        ],
+        "rules": {
+          "import/no-anonymous-default-export": "off"
+        }
+      }
+    ]
+  },
+  "browserslist": {
+    "production": [
+      ">0.2%",
+      "not dead",
+      "not op_mini all"
+    ],
+    "development": [
+      "last 1 chrome version",
+      "last 1 firefox version",
+      "last 1 safari version"
+    ]
+  }
+}
diff --git a/pkgs/servers/misc/navidrome/ui.nix b/pkgs/servers/misc/navidrome/ui.nix
index 4803b5d67c7a..522cfcf30af2 100644
--- a/pkgs/servers/misc/navidrome/ui.nix
+++ b/pkgs/servers/misc/navidrome/ui.nix
@@ -6,6 +6,7 @@ yarn2nix-moretea.mkYarnPackage rec {
   pname = "navidrome-ui";
   version = import ./version.nix;
 
+  packageJSON = ./package.json;
   yarnNix = ./yarndeps.nix;
   yarnLock = ./yarn.lock;
 
diff --git a/pkgs/servers/misc/navidrome/update.sh b/pkgs/servers/misc/navidrome/update.sh
index 9e5121caf439..ebbaed12a66f 100755
--- a/pkgs/servers/misc/navidrome/update.sh
+++ b/pkgs/servers/misc/navidrome/update.sh
@@ -30,7 +30,7 @@ yarn2nix --lockfile=$dirname/yarn.lock > $dirname/yarndeps.nix
 echo "ran yarn2nix"
 
 echo "cleaning up"
-rm -rf node_modules/ package.json
+rm -rf node_modules/
 
 echo "running nix-build for ui"
 nix-build -A navidrome.ui "$nixpkgs"
