From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yarn2nix: fix "rev is not defined"
Date: Sun, 10 Oct 2021 20:02:16 +0000
Message-ID: <141207.patch.1e27c78dea75@nixpkgs.nixlore.dev>
In-Reply-To: <141207@nixpkgs.nixlore.dev>
References: <141207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141207/commits/1e27c78dea75caf5c344ec7fabd6f3ac36b6638d
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Must have been broken when incorperating comments on #136922
---
 .../tools/yarn2nix-moretea/yarn2nix/lib/generateNix.js          | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/generateNix.js b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/generateNix.js
index c0ec1751ed15..1e7b4f341002 100644
--- a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/generateNix.js
+++ b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/generateNix.js
@@ -89,7 +89,7 @@ function fetchLockedDep(builtinFetchGit) {
 
       const [_, branch] = nameWithVersion.split('#')
 
-      return fetchgit(fileName, githubUrl, rev, branch || 'master', builtinFetchGit)
+      return fetchgit(fileName, githubUrl, githubRev, branch || 'master', builtinFetchGit)
     }
 
     if (url.startsWith('git+') || url.startsWith("git:")) {
