From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wfuzz: switch to pytestCheckHook
Date: Mon, 28 Dec 2020 11:51:58 +0000
Message-ID: <107789.patch.24ad2c84c824@nixpkgs.nixlore.dev>
In-Reply-To: <107789@nixpkgs.nixlore.dev>
References: <107789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107789/commits/24ad2c84c82427d5309e33fab37c30d530565a31
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wfuzz/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/wfuzz/default.nix b/pkgs/development/python-modules/wfuzz/default.nix
index f6a86b7b5ed5..f42df0054952 100644
--- a/pkgs/development/python-modules/wfuzz/default.nix
+++ b/pkgs/development/python-modules/wfuzz/default.nix
@@ -12,6 +12,7 @@
 , pycurl
 , pyparsing
 , pytest
+, pytestCheckHook
 , setuptools
 , six
 , stdenv
@@ -44,15 +45,15 @@ buildPythonPackage rec {
   checkInputs = [
     netaddr
     pytest
+    pytestCheckHook
   ] ++ lib.optionals isPy27 [
     mock
   ];
 
+  preCheck = "export HOME=$(mktemp -d)";
   # The skipped tests are requiring a local web server
-  checkPhase = ''
-    HOME=$TMPDIR pytest \
-      tests/test_{moduleman,filterintro,reqresp,api,clparser}.py
-  '';
+  pytestFlagsArray = [ "tests/test_{moduleman,filterintro,reqresp,api,clparser}.py" ];
+  pythonImportsCheck = [ "wfuzz" ];
 
   meta = with lib; {
     description = "Web content fuzzer to facilitate web applications assessments";
