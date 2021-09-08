From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/20] python3Packages.gast: use pytestCheckHook
Date: Wed, 08 Sep 2021 05:35:26 +0000
Message-ID: <137069.patch.87601a2eb31f@nixpkgs.nixlore.dev>
In-Reply-To: <137069@nixpkgs.nixlore.dev>
References: <137069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137069/commits/87601a2eb31f2d04a2cf9d42d3500f0df6cde91f
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gast/common.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/gast/common.nix b/pkgs/development/python-modules/gast/common.nix
index 867534844119..eeae30279a79 100644
--- a/pkgs/development/python-modules/gast/common.nix
+++ b/pkgs/development/python-modules/gast/common.nix
@@ -2,6 +2,7 @@
 , buildPythonPackage
 , fetchFromGitHub
 , lib
+, pytestCheckHook
 , sha256
 , version
 }:
@@ -17,7 +18,7 @@ buildPythonPackage rec {
     rev = version;
   };
 
-  checkInputs = [ astunparse ];
+  checkInputs = [ astunparse pytestCheckHook ];
 
   meta = with lib; {
     description = "GAST provides a compatibility layer between the AST of various Python versions, as produced by ast.parse from the standard ast module";
