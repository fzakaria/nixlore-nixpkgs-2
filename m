From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.pyrainbird: 1.0.0 -> 1.1.0 Diff: allenporter/pyrainbird@refs/tags/1.0.0...1.1.0
Date: Sat, 07 Jan 2023 12:35:58 +0000
Message-ID: <209469.patch.24b9734763fd@nixpkgs.nixlore.dev>
In-Reply-To: <209469@nixpkgs.nixlore.dev>
References: <209469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209469/commits/24b9734763fd56294d07515b70d5259babbfe98c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/allenporter/pyrainbird/releases/tag/1.1.0
---
 pkgs/development/python-modules/pyrainbird/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyrainbird/default.nix b/pkgs/development/python-modules/pyrainbird/default.nix
index 61d1ad389115..ccc3b90979aa 100644
--- a/pkgs/development/python-modules/pyrainbird/default.nix
+++ b/pkgs/development/python-modules/pyrainbird/default.nix
@@ -3,19 +3,19 @@
 , fetchFromGitHub
 , parameterized
 , pycryptodome
+, pydantic
 , pytest-aiohttp
 , pytestCheckHook
 , pythonOlder
 , pyyaml
 , requests
-, pydantic
 , requests-mock
 , responses
 }:
 
 buildPythonPackage rec {
   pname = "pyrainbird";
-  version = "1.0.0";
+  version = "1.1.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.9";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "allenporter";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-5IEzoxuwIzMfHzW0oD/LC+iWf+yC05nfCJd5tzMccrc=";
+    hash = "sha256-qAFc1LPGG8O46He2cjhs567yqaZy7d5CMeDH/sqnriw=";
   };
 
   postPatch = ''
@@ -37,6 +37,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     pycryptodome
+    pydantic
     pyyaml
     requests
   ];
@@ -47,7 +48,6 @@ buildPythonPackage rec {
     pytestCheckHook
     requests-mock
     responses
-    pydantic
   ];
 
   pythonImportsCheck = [
