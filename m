From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] implement suggestion
Date: Tue, 09 Nov 2021 16:02:02 +0000
Message-ID: <145212.patch.ab2e9ec19f3f@nixpkgs.nixlore.dev>
In-Reply-To: <145212@nixpkgs.nixlore.dev>
References: <145212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145212/commits/ab2e9ec19f3f0e01c27cfe5b0f628297f88e771e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b0ee1caddfcfa7fbbacb9203f75ee5c00de38bd7)
---
 .../yarn2nix/lib/generateNix.js                 | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/generateNix.js b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/generateNix.js
index 87fc5b378c78..8fed20d62589 100644
--- a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/generateNix.js
+++ b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/generateNix.js
@@ -67,7 +67,7 @@ function fetchgit(fileName, url, rev, branch, builtinFetchGit) {
 
 function fetchLockedDep(builtinFetchGit) {
   return function (pkg) {
-    let { nameWithVersion, resolved } = pkg
+    const { nameWithVersion, resolved } = pkg
 
     if (!resolved) {
       console.error(
@@ -76,14 +76,19 @@ function fetchLockedDep(builtinFetchGit) {
       return ''
     }
 
-    const fileName = urlToName(resolved.split('#')[0])
+    const [url, sha1OrRev] = resolved.split('#')
+
+    const fileName = urlToName(url)
 
     if (resolved.startsWith('https://codeload.github.com/')) {
-      let s = resolved.split('/')
-      resolved = `git+https://github.com/${s[3]}/${s[4]}.git#${s[6]}`
-    }
+      const s = resolved.split('/')
+      const githubUrl = `https://github.com/${s[3]}/${s[4]}.git`
+      const githubRev = s[6]
 
-    const [url, sha1OrRev] = resolved.split('#')
+      const [_, branch] = nameWithVersion.split('#')
+
+      return fetchgit(fileName, githubUrl, rev, branch || 'master', builtinFetchGit)
+    }
 
     if (url.startsWith('git+') || url.startsWith("git:")) {
       const rev = sha1OrRev
