From: "Bouke van der Bijl" <i@bou.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] yarn2nix: support https://github.com dependencies
Date: Fri, 27 Jan 2023 11:35:46 +0000
Message-ID: <212942.patch.50eac4fc5c8a@nixpkgs.nixlore.dev>
In-Reply-To: <212942@nixpkgs.nixlore.dev>
References: <212942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212942/commits/50eac4fc5c8a14cd4aaab73e43c6a5c9873a5b79
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../yarn2nix/lib/generateNix.js               | 19 +++++++++++++++++--
 .../yarn2nix/lib/urlToName.js                 |  9 ++++++++-
 2 files changed, 25 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/generateNix.js b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/generateNix.js
index 238fb744ab19..7d0e1eb65eaf 100644
--- a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/generateNix.js
+++ b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/generateNix.js
@@ -115,7 +115,7 @@ function fetchLockedDep(builtinFetchGit) {
       const githubUrl = `https://github.com/${s[3]}/${s[4]}.git`;
       const githubRev = s[6];
 
-      const [_, branch] = nameWithVersion.split("#");
+      const [, branch] = nameWithVersion.split("#");
 
       return fetchgit(
         fileName,
@@ -126,10 +126,25 @@ function fetchLockedDep(builtinFetchGit) {
       );
     }
 
+    if (resolved.startsWith("https://github.com/")) {
+      const s = resolved.split("/");
+
+      const [githubUrl, githubRev] = resolved.split("#");
+      const [, branch] = nameWithVersion.split("#");
+
+      return fetchgit(
+        fileName,
+        `${githubUrl}.git`,
+        githubRev,
+        branch || "master",
+        builtinFetchGit
+      );
+    }
+
     if (url.startsWith("git+") || url.startsWith("git:")) {
       const rev = sha1OrRev;
 
-      const [_, branch] = nameWithVersion.split("#");
+      const [, branch] = nameWithVersion.split("#");
 
       const urlForGit = url.replace(/^git\+/, "");
 
diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/urlToName.js b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/urlToName.js
index 2228e4eb487a..272c654dc9cb 100644
--- a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/urlToName.js
+++ b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/urlToName.js
@@ -8,6 +8,7 @@ const path = require("path");
 // - git+https://github.com/srghma/node-shell-quote.git
 // - git+https://1234user:1234pass@git.graphile.com/git/users/1234user/postgraphile-supporter.git
 // - https://codeload.github.com/Gargron/emoji-mart/tar.gz/934f314fd8322276765066e8a2a6be5bac61b1cf
+// - https://github.com/Gargron/emoji-mart#934f314fd8322276765066e8a2a6be5bac61b1cf
 
 function urlToName(url) {
   // Yarn generates `codeload.github.com` tarball URLs, where the final
@@ -20,9 +21,15 @@ function urlToName(url) {
     return path.basename(url);
   }
 
-  return url
+  let name = url
     .replace(/https:\/\/(.)*(.com)\//g, "") // prevents having long directory names
     .replace(/[@/%:-]/g, "_"); // replace @ and : and - and % characters with underscore
+
+  if (!(name.endsWith(".tar.gz") || name.endsWith(".tgz"))) {
+    name = name + ".tgz";
+  }
+
+  return name;
 }
 
 module.exports = urlToName;
