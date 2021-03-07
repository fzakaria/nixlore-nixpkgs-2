From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 64/81] pythonPackages.slackclient: switch to disabledTestPaths
Date: Sun, 07 Mar 2021 01:13:58 +0000
Message-ID: <115303.patch.c864c1e560ec@nixpkgs.nixlore.dev>
In-Reply-To: <115303@nixpkgs.nixlore.dev>
References: <115303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115303/commits/c864c1e560ec3be9559b65262a96cc291191c182
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/slackclient/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/slackclient/default.nix b/pkgs/development/python-modules/slackclient/default.nix
index 4a3c29272186..a005c7cdad90 100644
--- a/pkgs/development/python-modules/slackclient/default.nix
+++ b/pkgs/development/python-modules/slackclient/default.nix
@@ -20,7 +20,6 @@
 buildPythonPackage rec {
   pname = "python-slackclient";
   version = "2.9.3";
-
   disabled = !isPy3k;
 
   src = fetchFromGitHub {
@@ -50,7 +49,7 @@ buildPythonPackage rec {
   ];
 
   # Exclude tests that requires network features
-  pytestFlagsArray = [ "--ignore=integration_tests" ];
+  disabledTestPaths = [ "integration_tests" ];
   disabledTests = [ "test_start_raises_an_error_if_rtm_ws_url_is_not_returned" ];
 
   pythonImportsCheck = [ "slack" ];
