From: "Aaron Bieber" <aaron@bolddaemon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] elm-pages: set files/dirs as +w when copied during elm-init
Date: Thu, 05 Oct 2023 13:49:10 +0000
Message-ID: <259186.patch.d5b901282e31@nixpkgs.nixlore.dev>
In-Reply-To: <259186@nixpkgs.nixlore.dev>
References: <259186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259186/commits/d5b901282e31c0e692a34b8e3073f3af3e868ae3
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/elm/default.nix    |  1 +
 .../elm-pages-fix-init-read-only.patch        | 40 +++++++++++++++++++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/compilers/elm/packages/elm-pages-fix-init-read-only.patch

diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
index b96bd24deddb..296c815e31f6 100644
--- a/pkgs/development/compilers/elm/default.nix
+++ b/pkgs/development/compilers/elm/default.nix
@@ -247,6 +247,7 @@ in lib.makeScope pkgs.newScope (self: with self; {
           # see upstream issue https://github.com/dillonkearns/elm-pages/issues/305 for dealing with the read-only problem
           preFixup = ''
             patch $out/lib/node_modules/elm-pages/generator/src/codegen.js ${./packages/elm-pages-fix-read-only.patch}
+            patch $out/lib/node_modules/elm-pages/generator/src/init.js ${./packages/elm-pages-fix-init-read-only.patch}
           '';
 
           postFixup = ''
diff --git a/pkgs/development/compilers/elm/packages/elm-pages-fix-init-read-only.patch b/pkgs/development/compilers/elm/packages/elm-pages-fix-init-read-only.patch
new file mode 100644
index 000000000000..0001188ad68e
--- /dev/null
+++ b/pkgs/development/compilers/elm/packages/elm-pages-fix-init-read-only.patch
@@ -0,0 +1,40 @@
+diff --git a/generator/src/init.js b/generator/src/init.js
+index 3d8548c..90ee20d 100644
+--- a/generator/src/init.js
++++ b/generator/src/init.js
+@@ -3,6 +3,21 @@ const copySync = require("fs-extra").copySync;
+ const path = require("path");
+ const kleur = require("kleur");
+ 
++let walknDo = function(somePath, doStuff) {
++  doStuff(somePath, true);
++  const dir = fs.readdirSync(somePath)
++  dir.forEach((i) => {
++    let p = path.join(somePath, i);
++    const s = fs.statSync(p)
++    if (s.isDirectory()) {
++      walknDo(p, doStuff)
++    } else {
++      doStuff(p);
++    }
++  });
++}
++
++
+ /**
+  * @param {string} name
+  */
+@@ -15,6 +30,13 @@ async function run(name) {
+   if (!fs.existsSync(name)) {
+     try {
+       copySync(template, appRoot);
++      walknDo(appRoot, (file, isDir) => {
++        if (isDir) {
++          fs.chmodSync(file, 0o755);
++        } else {
++          fs.chmodSync(file, 0o644);
++        }
++      });
+       fs.renameSync(
+         path.resolve(appRoot, "gitignore"),
+         path.resolve(appRoot, ".gitignore")
