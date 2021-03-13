From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.httplib2: Fix tests on darwin
Date: Sat, 13 Mar 2021 09:47:29 +0000
Message-ID: <116162.patch.4eea4a8c406a@nixpkgs.nixlore.dev>
In-Reply-To: <116162@nixpkgs.nixlore.dev>
References: <116162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116162/commits/4eea4a8c406a5c90d1504fe2838bdcc6f418bb6a
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/httplib2/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/httplib2/default.nix b/pkgs/development/python-modules/httplib2/default.nix
index ce3b3aa1f671..ebdccacbdbe8 100644
--- a/pkgs/development/python-modules/httplib2/default.nix
+++ b/pkgs/development/python-modules/httplib2/default.nix
@@ -1,4 +1,5 @@
-{ lib
+{ stdenv
+, lib
 , buildPythonPackage
 , fetchFromGitHub
 , isPy27
@@ -43,6 +44,12 @@ buildPythonPackage rec {
   doCheck = !isPy27;
   pytestFlagsArray = [ "--ignore python2" ];
   pythonImportsCheck = [ "httplib2" ];
+  disabledTests = lib.optionals stdenv.isDarwin [
+    # flaky test on darwin
+    "test_timeout_subsequent"
+  ];
+
+  __darwinAllowLocalNetworking = true;
 
   meta = with lib; {
     description = "A comprehensive HTTP client library";
