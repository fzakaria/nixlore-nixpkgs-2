From: "Thomas Baggaley" <tom@baggale.yt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yarn2nix: support new yarn workspace json
Date: Fri, 24 Dec 2021 10:15:13 +0000
Message-ID: <151995.patch.c71c424189e2@nixpkgs.nixlore.dev>
In-Reply-To: <151995@nixpkgs.nixlore.dev>
References: <151995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151995/commits/c71c424189e2d1e2627ecf22caa3813dcf7081c8
X-GitHub-Login: tbaggaley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix
index b0bf715e66e8..7ff724aa50ef 100644
--- a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix
+++ b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix
@@ -168,7 +168,7 @@ in rec {
   let
     package = lib.importJSON packageJSON;
 
-    packageGlobs = package.workspaces;
+    packageGlobs = if lib.isList package.workspaces then package.workspaces else package.workspaces.packages;
 
     globElemToRegex = lib.replaceStrings ["*"] [".*"];
 
