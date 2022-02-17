From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyspnego: 0.3.1 -> 0.4.0
Date: Thu, 17 Feb 2022 08:52:12 +0000
Message-ID: <160440.patch.28380ecd1b95@nixpkgs.nixlore.dev>
In-Reply-To: <160440@nixpkgs.nixlore.dev>
References: <160440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160440/commits/28380ecd1b95ccfc7b9ea6ce8f466bfac108e78d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyspnego/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyspnego/default.nix b/pkgs/development/python-modules/pyspnego/default.nix
index 561ec037c0a2..f047ae79dfb0 100644
--- a/pkgs/development/python-modules/pyspnego/default.nix
+++ b/pkgs/development/python-modules/pyspnego/default.nix
@@ -13,7 +13,8 @@
 
 buildPythonPackage rec {
   pname = "pyspnego";
-  version = "0.3.1";
+  version = "0.4.0";
+  format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
@@ -21,7 +22,7 @@ buildPythonPackage rec {
     owner = "jborean93";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-f7CR7wMxHNNpxizV7MFCtWci3SSNvdx+W5i/rgOUSxY=";
+    hash = "sha256-p7MwSBK5AIneHQJs5aom9n0YDD+87uzSTbWen46LKZA=";
   };
 
   propagatedBuildInputs = [
@@ -44,7 +45,9 @@ buildPythonPackage rec {
 
   LC_ALL = "en_US.UTF-8";
 
-  pythonImportsCheck = [ "spnego" ];
+  pythonImportsCheck = [
+    "spnego"
+  ];
 
   meta = with lib; {
     description = "Python SPNEGO authentication library";
