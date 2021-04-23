From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.httplib2: disable test_timeout_subsequent on darwin
Date: Fri, 23 Apr 2021 13:52:02 +0000
Message-ID: <120343.patch.21294b470cc4@nixpkgs.nixlore.dev>
In-Reply-To: <120343@nixpkgs.nixlore.dev>
References: <120343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120343/commits/21294b470cc44a8634915f4564190e72ad8aa9ad
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/httplib2/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/httplib2/default.nix b/pkgs/development/python-modules/httplib2/default.nix
index 40cd705f0901..40bfe4d3e884 100644
--- a/pkgs/development/python-modules/httplib2/default.nix
+++ b/pkgs/development/python-modules/httplib2/default.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , buildPythonPackage
 , fetchFromGitHub
 , isPy27
@@ -44,9 +45,12 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  pytestFlagsArray = [ "--ignore python2" ];
+  disabledTests = lib.optionals (stdenv.isDarwin) [
+    # fails with HTTP 408 Request Timeout, instead of expected 200 OK
+    "test_timeout_subsequent"
+  ];
 
-  __darwinAllowLocalNetworking = true;
+  pytestFlagsArray = [ "--ignore python2" ];
 
   meta = with lib; {
     description = "A comprehensive HTTP client library";
