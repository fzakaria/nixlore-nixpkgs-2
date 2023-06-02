From: "Alexander Koval" <kovalidis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Replace fetchgit with fetchFromGitHub
Date: Fri, 02 Jun 2023 16:02:08 +0000
Message-ID: <235615.patch.b6eda99683d5@nixpkgs.nixlore.dev>
In-Reply-To: <235615@nixpkgs.nixlore.dev>
References: <235615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235615/commits/b6eda99683d5a4df2d942158a03d99094b6241b1
X-GitHub-Login: anti-social
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rye/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/rye/default.nix b/pkgs/development/tools/rye/default.nix
index b047c6c49e5f..88b1cc2ea78b 100644
--- a/pkgs/development/tools/rye/default.nix
+++ b/pkgs/development/tools/rye/default.nix
@@ -1,5 +1,5 @@
 { lib
-, fetchgit
+, fetchFromGitHub
 , rustPlatform
 , bashInteractive
 , git
@@ -13,8 +13,9 @@ rustPlatform.buildRustPackage rec {
   pname = "rye";
   version = "0.6.0";
 
-  src = fetchgit {
-    url = "https://github.com/mitsuhiko/${pname}.git";
+  src = fetchFromGitHub {
+    owner = "mitsuhiko";
+    repo = pname;
     rev = version;
     # One of the tests runs git command so we need .git directory there
     leaveDotGit = true;
