From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.pykira: disable on older Python releases
Date: Tue, 18 Oct 2022 19:57:10 +0000
Message-ID: <196642.patch.12f072da8ac1@nixpkgs.nixlore.dev>
In-Reply-To: <196642@nixpkgs.nixlore.dev>
References: <196642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196642/commits/12f072da8ac12de161213e3999a0a4835da3f0b0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pykira/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pykira/default.nix b/pkgs/development/python-modules/pykira/default.nix
index 9286a9f971ea..b07660d381df 100644
--- a/pkgs/development/python-modules/pykira/default.nix
+++ b/pkgs/development/python-modules/pykira/default.nix
@@ -1,20 +1,27 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "pykira";
   version = "0.1.3";
+  format = "setuptools";
 
+  disabled = pythonOlder "3.7";
+ 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-MMjmA5N9Ms40eJP9fDDq+LIoPduAnqVrbNLXm+Vl5qw=";
+    hash = "sha256-MMjmA5N9Ms40eJP9fDDq+LIoPduAnqVrbNLXm+Vl5qw=";
   };
 
   # Project has no tests
   doCheck = false;
-  pythonImportsCheck = [ "pykira" ];
+
+  pythonImportsCheck = [
+    "pykira"
+  ];
 
   meta = with lib; {
     description = "Python module to interact with Kira modules";
