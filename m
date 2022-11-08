From: "Jairo Llopis" <973709+yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pre-commit-hooks: use lib.optionals helper for clarity
Date: Tue, 08 Nov 2022 08:56:12 +0000
Message-ID: <200178.patch.57953424f07c@nixpkgs.nixlore.dev>
In-Reply-To: <200178@nixpkgs.nixlore.dev>
References: <200178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200178/commits/57953424f07cf1dd44a6d2995af10412983f8903
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
---
 pkgs/development/python-modules/pre-commit-hooks/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pre-commit-hooks/default.nix b/pkgs/development/python-modules/pre-commit-hooks/default.nix
index 39e3aa9657b5..db3aef0b2bb0 100644
--- a/pkgs/development/python-modules/pre-commit-hooks/default.nix
+++ b/pkgs/development/python-modules/pre-commit-hooks/default.nix
@@ -25,7 +25,9 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     ruamel-yaml
-  ] ++ (if (pythonOlder "3.11") then [tomli] else []);
+  ] ++ lib.optionals (pythonOlder "3.11") [
+    tomli
+  ];
 
   checkInputs = [
     git
