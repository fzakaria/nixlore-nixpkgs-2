From: =?utf-8?q?PedroHLC_=E2=98=AD?= <root@pedrohlc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] elmPackages.elm-pages: update NEW patch for 3.0.x
Date: Thu, 05 Oct 2023 13:49:11 +0000
Message-ID: <259186.patch.da6dea3c55c1@nixpkgs.nixlore.dev>
In-Reply-To: <259186@nixpkgs.nixlore.dev>
References: <259186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259186/commits/da6dea3c55c13f7a7df6c072d0d9fa4ac87f7986
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elm/packages/elm-pages-fix-init-read-only.patch | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/elm/packages/elm-pages-fix-init-read-only.patch b/pkgs/development/compilers/elm/packages/elm-pages-fix-init-read-only.patch
index 0001188ad68e..9704ef9f7c08 100644
--- a/pkgs/development/compilers/elm/packages/elm-pages-fix-init-read-only.patch
+++ b/pkgs/development/compilers/elm/packages/elm-pages-fix-init-read-only.patch
@@ -1,10 +1,10 @@
 diff --git a/generator/src/init.js b/generator/src/init.js
-index 3d8548c..90ee20d 100644
+index 06386ff..7127dae 100644
 --- a/generator/src/init.js
 +++ b/generator/src/init.js
-@@ -3,6 +3,21 @@ const copySync = require("fs-extra").copySync;
- const path = require("path");
- const kleur = require("kleur");
+@@ -6,6 +6,20 @@ import { fileURLToPath } from "url";
+ const __filename = fileURLToPath(import.meta.url);
+ const __dirname = path.dirname(__filename);
  
 +let walknDo = function(somePath, doStuff) {
 +  doStuff(somePath, true);
@@ -19,15 +19,14 @@ index 3d8548c..90ee20d 100644
 +    }
 +  });
 +}
-+
 +
  /**
   * @param {string} name
   */
-@@ -15,6 +30,13 @@ async function run(name) {
+@@ -18,6 +32,13 @@ export async function run(name) {
    if (!fs.existsSync(name)) {
      try {
-       copySync(template, appRoot);
+       await fsExtra.copy(template, appRoot);
 +      walknDo(appRoot, (file, isDir) => {
 +        if (isDir) {
 +          fs.chmodSync(file, 0o755);
