From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.ariadne: add changelog to meta
Date: Wed, 28 Dec 2022 22:32:55 +0000
Message-ID: <208163.patch.b4232eae0696@nixpkgs.nixlore.dev>
In-Reply-To: <208163@nixpkgs.nixlore.dev>
References: <208163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208163/commits/b4232eae0696a3d5db9d5d8489b6873b60ecc82c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ariadne/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ariadne/default.nix b/pkgs/development/python-modules/ariadne/default.nix
index a512ce8f9694..5cc178db5b79 100644
--- a/pkgs/development/python-modules/ariadne/default.nix
+++ b/pkgs/development/python-modules/ariadne/default.nix
@@ -1,8 +1,8 @@
-{ buildPythonPackage
+{ lib
+, buildPythonPackage
 , fetchFromGitHub
 , freezegun
 , graphql-core
-, lib
 , opentracing
 , pytest-asyncio
 , pytest-mock
@@ -24,7 +24,11 @@ buildPythonPackage rec {
     hash = "sha256-HiIg+80vaMzQdqF2JKzP7oZzfpqSTrumXmUHGLT/wF8=";
   };
 
-  propagatedBuildInputs = [ graphql-core starlette typing-extensions ];
+  propagatedBuildInputs = [
+    graphql-core
+    starlette
+    typing-extensions
+  ];
 
   checkInputs = [
     freezegun
@@ -39,6 +43,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python library for implementing GraphQL servers using schema-first approach";
     homepage = "https://ariadnegraphql.org";
+    changelog = "https://github.com/mirumee/ariadne/blob/${version}/CHANGELOG.md";
     license = licenses.bsd3;
     maintainers = with maintainers; [ samuela ];
   };
