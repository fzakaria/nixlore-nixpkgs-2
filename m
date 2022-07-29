From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.detect-secrets: disable on older Python releases
Date: Fri, 29 Jul 2022 05:53:58 +0000
Message-ID: <183593.patch.aae27d675b19@nixpkgs.nixlore.dev>
In-Reply-To: <183593@nixpkgs.nixlore.dev>
References: <183593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183593/commits/aae27d675b19ac1331e9939018c5ae8d08b6f9f0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/detect-secrets/default.nix          | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/detect-secrets/default.nix b/pkgs/development/python-modules/detect-secrets/default.nix
index 9a69c8f48697..a46c445be944 100644
--- a/pkgs/development/python-modules/detect-secrets/default.nix
+++ b/pkgs/development/python-modules/detect-secrets/default.nix
@@ -2,11 +2,11 @@
 , buildPythonPackage
 , fetchFromGitHub
 , gibberish-detector
-, isPy27
 , mock
 , pkgs
 , pyahocorasick
 , pytestCheckHook
+, pythonOlder
 , pyyaml
 , requests
 , responses
@@ -16,7 +16,9 @@
 buildPythonPackage rec {
   pname = "detect-secrets";
   version = "1.3.0";
-  disabled = isPy27;
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "Yelp";
@@ -58,7 +60,9 @@ buildPythonPackage rec {
     "test_start_halfway"
   ];
 
-  pythonImportsCheck = [ "detect_secrets" ];
+  pythonImportsCheck = [
+    "detect_secrets"
+  ];
 
   meta = with lib; {
     description = "An enterprise friendly way of detecting and preventing secrets in code";
