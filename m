From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update pkgs/build-support/fetchgithub/default.nix
Date: Fri, 19 Feb 2021 14:12:28 +0000
Message-ID: <113689.patch.4f709ba2456e@nixpkgs.nixlore.dev>
In-Reply-To: <113689@nixpkgs.nixlore.dev>
References: <113689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113689/commits/4f709ba2456e2eebb0894eccb31bbae7258b5f53
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: sternenseemann <sternenseemann@systemli.org>
---
 pkgs/build-support/fetchgit/nix-prefetch-git | 2 +-
 pkgs/build-support/fetchgithub/default.nix   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
index c5890a0e8c68..2a1c98bd3380 100755
--- a/pkgs/build-support/fetchgit/nix-prefetch-git
+++ b/pkgs/build-support/fetchgit/nix-prefetch-git
@@ -159,7 +159,7 @@ checkout_hash(){
     else
         clean_git fetch -t ${builder:+--progress} origin || return 1
     fi
-    
+
     local object_type=$(git cat-file -t "$hash")
     if [[ "$object_type" == "commit" ]]; then
         clean_git checkout -b "$branchName" "$hash" || return 1
diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index 63884739b06b..373d0f4c6604 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -29,7 +29,7 @@ let
     '';
     netrcImpureEnvVars = [ "${varBase}USERNAME" "${varBase}PASSWORD" ];
   };
-  fetcherArgs = (if useFetchGit || sparseCheckout != null
+  fetcherArgs = (if useFetchGit
     then {
       inherit rev deepClone fetchSubmodules sparseCheckout; url = "${baseUrl}.git";
     } // lib.optionalAttrs (leaveDotGit != null) { inherit leaveDotGit; }
