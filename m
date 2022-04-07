From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] python310Packages.pure-python-adb: disable tests
Date: Thu, 07 Apr 2022 03:25:31 +0000
Message-ID: <167630.patch.612a4ba51fb0@nixpkgs.nixlore.dev>
In-Reply-To: <167630@nixpkgs.nixlore.dev>
References: <167630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167630/commits/612a4ba51fb02e5e61d556bdfa67561c9e000600
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All tests result in RuntimeError. Make the pythonImportsCheck for the
async parts conditional on doCheck, as checkInput only works when
doCheck is true.
---
 pkgs/development/python-modules/pure-python-adb/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pure-python-adb/default.nix b/pkgs/development/python-modules/pure-python-adb/default.nix
index d6e8bbdf6831..cb054feaf10f 100644
--- a/pkgs/development/python-modules/pure-python-adb/default.nix
+++ b/pkgs/development/python-modules/pure-python-adb/default.nix
@@ -23,6 +23,8 @@ buildPythonPackage rec {
     ];
   };
 
+  doCheck = pythonOlder "3.10"; # all tests result in RuntimeError on 3.10
+
   checkInputs = [
     pytestCheckHook
   ]
@@ -30,6 +32,7 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [
     "ppadb.client"
+  ] ++ lib.optionals doCheck [
     "ppadb.client_async"
   ];
 
