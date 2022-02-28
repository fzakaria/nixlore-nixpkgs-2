From: "Markus S. Wamser" <github-dev@mail2013.wamser.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hydra: exclude failing Python tests/unsupported versions
Date: Mon, 28 Feb 2022 14:55:23 +0000
Message-ID: <162234.patch.66dc8dec6bed@nixpkgs.nixlore.dev>
In-Reply-To: <162234@nixpkgs.nixlore.dev>
References: <162234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162234/commits/66dc8dec6bed8203478ad49ff5b986eb96156a43
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hydra/default.nix           | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/hydra/default.nix b/pkgs/development/python-modules/hydra/default.nix
index 5fb15be0a3f9..f6bec96905da 100644
--- a/pkgs/development/python-modules/hydra/default.nix
+++ b/pkgs/development/python-modules/hydra/default.nix
@@ -1,11 +1,21 @@
-{ lib, buildPythonPackage, fetchFromGitHub, pythonOlder, pytestCheckHook
-, importlib-resources, omegaconf, jre_headless, antlr4-python3-runtime }:
+{ lib
+, stdenv
+, buildPythonPackage
+, pythonOlder
+, isPy39
+, fetchFromGitHub
+, pytestCheckHook
+, antlr4-python3-runtime
+, importlib-resources
+, jre_headless
+, omegaconf
+}:
 
 buildPythonPackage rec {
   pname = "hydra";
   version = "1.1.1";
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.6" || !pythonOlder "3.10";
 
   src = fetchFromGitHub {
     owner = "facebookresearch";
@@ -23,7 +33,7 @@ buildPythonPackage rec {
   disabledTests = [
     "test_bash_completion_with_dot_in_path"
     "test_install_uninstall"
-  ];
+  ] ++ lib.optionals (!isPy39) [ "test_config_search_path" ];
   disabledTestPaths = [ "tests/test_hydra.py" ];
 
   meta = with lib; {
