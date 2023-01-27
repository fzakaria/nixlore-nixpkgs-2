From: "Kalle Jepsen" <git@ksonj.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.pythran: remove unused dependencies
Date: Fri, 27 Jan 2023 07:42:44 +0000
Message-ID: <212913.patch.f5d31fb378c4@nixpkgs.nixlore.dev>
In-Reply-To: <212913@nixpkgs.nixlore.dev>
References: <212913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212913/commits/f5d31fb378c49cb9fea2bad1f37d6ac19fb7af9b
X-GitHub-Login: ksonj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

networkx, six and decorator are no longer necessary as of version
0.9.12. See changelog at https://github.com/serge-sans-paille/pythran/blob/0.9.12/Changelog
---
 pkgs/development/python-modules/pythran/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/python-modules/pythran/default.nix b/pkgs/development/python-modules/pythran/default.nix
index 0e09a198ab70..6d6aa156db49 100644
--- a/pkgs/development/python-modules/pythran/default.nix
+++ b/pkgs/development/python-modules/pythran/default.nix
@@ -4,10 +4,7 @@
 , fetchFromGitHub
 , openmp
 , ply
-, networkx
-, decorator
 , gast
-, six
 , numpy
 , beniget
 , isPy3k
@@ -38,10 +35,7 @@ in buildPythonPackage rec {
 
   propagatedBuildInputs = [
     ply
-    networkx
-    decorator
     gast
-    six
     numpy
     beniget
   ];
