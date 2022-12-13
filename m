From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] element-{web,desktop}: 1.11.15 -> 1.11.16
Date: Tue, 13 Dec 2022 21:22:20 +0000
Message-ID: <205972.patch.42a73d6f35e8@nixpkgs.nixlore.dev>
In-Reply-To: <205972@nixpkgs.nixlore.dev>
References: <205972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205972/commits/42a73d6f35e8f430624d5add049fea17c0656190
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of 8e832b78fdb99c22e254a001028f84a5cb1a81ee to 22.05.

ChangeLog web: https://github.com/vector-im/element-web/releases/tag/v1.11.16
ChangeLog desktop: https://github.com/vector-im/element-desktop/releases/tag/v1.11.16
---
 .../element/element-desktop-package.json                  | 7 ++++---
 .../instant-messengers/element/element-desktop.nix        | 2 ++
 .../networking/instant-messengers/element/pin.json        | 8 ++++----
 3 files changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/element/element-desktop-package.json b/pkgs/applications/networking/instant-messengers/element/element-desktop-package.json
index fda4982fa8a7..e6632af00e01 100644
--- a/pkgs/applications/networking/instant-messengers/element/element-desktop-package.json
+++ b/pkgs/applications/networking/instant-messengers/element/element-desktop-package.json
@@ -2,7 +2,7 @@
   "name": "element-desktop",
   "productName": "Element",
   "main": "lib/electron-main.js",
-  "version": "1.11.15",
+  "version": "1.11.16",
   "description": "A feature-rich client for Matrix.org",
   "author": "Element",
   "repository": {
@@ -50,6 +50,7 @@
     "request": "^2.88.2"
   },
   "devDependencies": {
+    "@aws-sdk/client-s3": "^3.213.0",
     "@babel/core": "^7.18.10",
     "@babel/preset-env": "^7.18.10",
     "@babel/preset-typescript": "^7.18.6",
@@ -70,7 +71,7 @@
     "babel-jest": "^28.1.3",
     "chokidar": "^3.5.2",
     "detect-libc": "^1.0.3",
-    "electron": "20.3.4",
+    "electron": "^21",
     "electron-builder": "^23.6.0",
     "electron-builder-squirrel-windows": "^23.6.0",
     "electron-devtools-installer": "^3.1.1",
@@ -93,7 +94,7 @@
     "rimraf": "^3.0.2",
     "tar": "^6.1.2",
     "ts-jest": "^28.0.8",
-    "ts-node": "^10.4.0",
+    "ts-node": "^10.9.1",
     "typescript": "4.5.5"
   },
   "hakDependencies": {
diff --git a/pkgs/applications/networking/instant-messengers/element/element-desktop.nix b/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
index fb8fe8d233ed..9f9acacb2ef4 100644
--- a/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
+++ b/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
@@ -112,6 +112,8 @@ mkYarnPackage rec {
     mimeTypes = [ "x-scheme-handler/element" ];
   };
 
+  dontPatchShebangs = true;
+
   passthru = {
     updateScript = ./update.sh;
 
diff --git a/pkgs/applications/networking/instant-messengers/element/pin.json b/pkgs/applications/networking/instant-messengers/element/pin.json
index b0bb59a4d288..dbfb4897b2bb 100644
--- a/pkgs/applications/networking/instant-messengers/element/pin.json
+++ b/pkgs/applications/networking/instant-messengers/element/pin.json
@@ -1,6 +1,6 @@
 {
-  "version": "1.11.15",
-  "desktopSrcHash": "l+IjI3uvnOjaJA6IszDSuOO08SMqbUf8rI/u12g5Rxo=",
-  "desktopYarnHash": "024vd7xiwialfrag325558qjrqlfxzy9xq7jb15ysawand1k2xyv",
-  "webHash": "05q60p06y6z82g11nnc5w1rz069cyii64b77zrdag4v6gfap6b1d"
+  "version": "1.11.16",
+  "desktopSrcHash": "EeED62HRpaWN91yxcDvwwNUWmDRU38lyT5ba1S4go6Q=",
+  "desktopYarnHash": "1f0bghcbzab2dkvxmvhhc0dzyk3js09v2sh93gsjsq9mkhld1k0w",
+  "webHash": "0phkgk0f2b12q2b4z3j7glxjf2a3kvz7yw71yccgndgwa4f4wn8r"
 }
