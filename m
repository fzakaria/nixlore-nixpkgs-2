From: "Jean-Paul Calderone" <exarkun@twistedmatrix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.collections-extended: add missing checkInput
Date: Thu, 31 Mar 2022 17:46:49 +0000
Message-ID: <166601.patch.3927db5da5f9@nixpkgs.nixlore.dev>
In-Reply-To: <166601@nixpkgs.nixlore.dev>
References: <166601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166601/commits/3927db5da5f92792c66a1e94a66c0e96d7560b6a
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test suite requires hypothesis and the check phase fails without it.
---
 .../development/python-modules/collections-extended/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/collections-extended/default.nix b/pkgs/development/python-modules/collections-extended/default.nix
index b51a458109c9..c6c3021a2e71 100644
--- a/pkgs/development/python-modules/collections-extended/default.nix
+++ b/pkgs/development/python-modules/collections-extended/default.nix
@@ -3,6 +3,7 @@
 , fetchFromGitHub
 , pythonOlder
 , poetry-core
+, hypothesis
 , pytestCheckHook
 }:
 buildPythonPackage rec {
@@ -25,6 +26,7 @@ buildPythonPackage rec {
 
   checkInputs = [
     pytestCheckHook
+    hypothesis
   ];
 
   pythonImportsCheck = [ "collections_extended" ];
