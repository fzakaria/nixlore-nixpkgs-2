From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] draft: yarn2nix: handle codeload.github.com uris
Date: Tue, 09 Nov 2021 16:02:01 +0000
Message-ID: <145212.patch.44929d8c94cb@nixpkgs.nixlore.dev>
In-Reply-To: <145212@nixpkgs.nixlore.dev>
References: <145212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145212/commits/44929d8c94cb689253295b5af2967f7a2569254d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2605661aa04a557d7f2d4897e0e3addf287a14de)
---
 .../tools/yarn2nix-moretea/yarn2nix/bin/yarn2nix.js   | 10 +++++-----
 .../yarn2nix-moretea/yarn2nix/lib/generateNix.js      | 11 ++++++++---
 2 files changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/bin/yarn2nix.js b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/bin/yarn2nix.js
index d4f160b124d7..d6b4dcf358c3 100755
--- a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/bin/yarn2nix.js
+++ b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/bin/yarn2nix.js
@@ -53,7 +53,7 @@ if (json.type !== 'success') {
 
 // Check for missing hashes in the yarn.lock and patch if necessary
 
-const pkgs = R.pipe(
+let pkgs = R.pipe(
   mapObjIndexedReturnArray((value, key) => ({
     ...value,
     nameWithVersion: key,
@@ -61,10 +61,10 @@ const pkgs = R.pipe(
   R.uniqBy(R.prop('resolved')),
 )(json.object)
 
-const fixedPkgsPromises = R.map(fixPkgAddMissingSha1, pkgs)
-
 ;(async () => {
-  const fixedPkgs = await Promise.all(fixedPkgsPromises)
+  if (!options['--no-patch']) {
+    pkgs = await R.map(fixPkgAddMissingSha1, pkgs)
+  }
 
   const origJson = lockfile.parse(data)
 
@@ -81,7 +81,7 @@ const fixedPkgsPromises = R.map(fixPkgAddMissingSha1, pkgs)
 
   if (!options['--no-nix']) {
     // print to stdout
-    console.log(generateNix(fixedPkgs, options['--builtin-fetchgit']))
+    console.log(generateNix(pkgs, options['--builtin-fetchgit']))
   }
 })().catch(error => {
   console.error(error)
diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/generateNix.js b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/generateNix.js
index 144f1fdc9877..87fc5b378c78 100644
--- a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/generateNix.js
+++ b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/generateNix.js
@@ -67,7 +67,7 @@ function fetchgit(fileName, url, rev, branch, builtinFetchGit) {
 
 function fetchLockedDep(builtinFetchGit) {
   return function (pkg) {
-    const { nameWithVersion, resolved } = pkg
+    let { nameWithVersion, resolved } = pkg
 
     if (!resolved) {
       console.error(
@@ -76,9 +76,14 @@ function fetchLockedDep(builtinFetchGit) {
       return ''
     }
 
-    const [url, sha1OrRev] = resolved.split('#')
+    const fileName = urlToName(resolved.split('#')[0])
+
+    if (resolved.startsWith('https://codeload.github.com/')) {
+      let s = resolved.split('/')
+      resolved = `git+https://github.com/${s[3]}/${s[4]}.git#${s[6]}`
+    }
 
-    const fileName = urlToName(url)
+    const [url, sha1OrRev] = resolved.split('#')
 
     if (url.startsWith('git+') || url.startsWith("git:")) {
       const rev = sha1OrRev
