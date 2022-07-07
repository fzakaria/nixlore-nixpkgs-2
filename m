From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gfold: refactoring
Date: Thu, 07 Jul 2022 14:58:54 +0000
Message-ID: <180546.patch.a032fda79cfe@nixpkgs.nixlore.dev>
In-Reply-To: <180546@nixpkgs.nixlore.dev>
References: <180546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180546/commits/a032fda79cfeaf99865d1a85c3d9cb4763313254
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-and-tools/gfold/default.nix    | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/version-management/git-and-tools/gfold/default.nix b/pkgs/applications/version-management/git-and-tools/gfold/default.nix
index 88fa12ae12ad..1c0de2b585f2 100644
--- a/pkgs/applications/version-management/git-and-tools/gfold/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/gfold/default.nix
@@ -10,12 +10,9 @@
 , testers
 }:
 
-let
+rustPlatform.buildRustPackage rec {
   pname = "gfold";
   version = "4.0.1";
-in
-rustPlatform.buildRustPackage {
-  inherit pname version;
 
   src = fetchFromGitHub {
     owner = "nickgerace";
@@ -35,8 +32,7 @@ rustPlatform.buildRustPackage {
   };
 
   meta = with lib; {
-    description =
-      "CLI tool to help keep track of your Git repositories, written in Rust";
+    description = "CLI tool for tracking Git repositories";
     homepage = "https://github.com/nickgerace/gfold";
     license = licenses.asl20;
     maintainers = [ maintainers.shanesveller ];
