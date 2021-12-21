From: "Sebastian Pipping" <sebastian@pipping.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-delete-merged-branches: Fix >=6.3.0 dependencies
Date: Tue, 21 Dec 2021 23:27:28 +0000
Message-ID: <151648.patch.68bc9dd93bda@nixpkgs.nixlore.dev>
In-Reply-To: <151648@nixpkgs.nixlore.dev>
References: <151648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151648/commits/68bc9dd93bdaaf31dca02ec6cfff27d05f27d1b5
X-GitHub-Login: hartwork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related change upstream:
https://github.com/hartwork/git-delete-merged-branches/commit/440513c21e7b332c6b285d9f9a35354b62c74f15#diff-60f61ab7a8d1910d86d9fda2261620314edcae5894d5aaa236b821c7256badd7L36
---
 .../git-and-tools/git-delete-merged-branches/default.nix        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/git-and-tools/git-delete-merged-branches/default.nix b/pkgs/applications/version-management/git-and-tools/git-delete-merged-branches/default.nix
index 3e49af5bbb9c..c128536d3434 100644
--- a/pkgs/applications/version-management/git-and-tools/git-delete-merged-branches/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git-delete-merged-branches/default.nix
@@ -13,7 +13,7 @@ python3Packages.buildPythonApplication rec {
 
   propagatedBuildInputs = with python3Packages; [
     colorama
-    clintermission
+    prompt-toolkit
   ];
 
   checkInputs = [ git ]
