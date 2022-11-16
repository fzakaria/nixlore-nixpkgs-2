From: "Arthur Gautier" <arthur.gautier@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] part ways with leaveDotGit
Date: Wed, 16 Nov 2022 18:58:19 +0000
Message-ID: <201537.patch.12df3ab954b5@nixpkgs.nixlore.dev>
In-Reply-To: <201537@nixpkgs.nixlore.dev>
References: <201537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201537/commits/12df3ab954b577939c1481d6127c9c50ecfe01e1
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/zlint/default.nix | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/security/zlint/default.nix b/pkgs/tools/security/zlint/default.nix
index 9d85b181a622..cdc4bc36d748 100644
--- a/pkgs/tools/security/zlint/default.nix
+++ b/pkgs/tools/security/zlint/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildGoModule
 , fetchFromGitHub
-, git
 , testers
 , zlint
 }:
@@ -14,8 +13,7 @@ buildGoModule rec {
     owner = "zmap";
     repo = "zlint";
     rev = "v${version}";
-    leaveDotGit = true;
-    hash = "sha256-1T8WAWsivSEB2xVEM+GpWJuD3DGXPa9uNpuN6/ABsns=";
+    hash = "sha256-l39GdfEKUAw5DQNjx6ZBgfGtengRlUUasm0G07kAA2A=";
   };
 
   modRoot = "v3";
@@ -38,12 +36,8 @@ buildGoModule rec {
     "-X main.version=${version}"
   ];
 
-  checkInputs = [ git ];
-
-  preCheck = ''
-    # Test all targets.
-    unset subPackages
-  '';
+  # Checks rely on .git directory, leaveDotGit makes the source derivation flaky.
+  doCheck = false;
 
   passthru.tests.version = testers.testVersion {
     package = zlint;
