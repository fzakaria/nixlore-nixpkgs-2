From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python310Packages.transaction: disable on unsupported Python releases
Date: Sat, 18 Mar 2023 21:27:07 +0000
Message-ID: <221901.patch.a13f97beff2e@nixpkgs.nixlore.dev>
In-Reply-To: <221901@nixpkgs.nixlore.dev>
References: <221901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221901/commits/a13f97beff2e1125161c8f3f7fb97bc1fa88df89
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add format
---
 .../python-modules/transaction/default.nix            | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/transaction/default.nix b/pkgs/development/python-modules/transaction/default.nix
index bf5231be314d..e7f54db84e56 100644
--- a/pkgs/development/python-modules/transaction/default.nix
+++ b/pkgs/development/python-modules/transaction/default.nix
@@ -3,18 +3,25 @@
 , buildPythonPackage
 , zope_interface
 , mock
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "transaction";
   version = "3.1.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-ZdCx6pLb58Tjsjf7a9i0Heoj10Wee92MOIC//a+RL6Q=";
+    hash = "sha256-ZdCx6pLb58Tjsjf7a9i0Heoj10Wee92MOIC//a+RL6Q=";
   };
 
-  propagatedBuildInputs = [ zope_interface mock ];
+  propagatedBuildInputs = [
+    zope_interface
+    mock
+  ];
 
   meta = with lib; {
     description = "Transaction management";
