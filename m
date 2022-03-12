From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pymediaroom: 0.6.4.1 -> 0.6.5
Date: Sat, 12 Mar 2022 11:53:44 +0000
Message-ID: <163825.patch.fd0f34dbe6e0@nixpkgs.nixlore.dev>
In-Reply-To: <163825@nixpkgs.nixlore.dev>
References: <163825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163825/commits/fd0f34dbe6e08ed08c5b387a64743a949cc7d483
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymediaroom/default.nix          | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pymediaroom/default.nix b/pkgs/development/python-modules/pymediaroom/default.nix
index e977cb23d752..f789a4cff617 100644
--- a/pkgs/development/python-modules/pymediaroom/default.nix
+++ b/pkgs/development/python-modules/pymediaroom/default.nix
@@ -8,14 +8,16 @@
 
 buildPythonPackage rec {
   pname = "pymediaroom";
-  version = "0.6.4.1";
-  disabled = pythonOlder "3.5";
+  version = "0.6.5";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "dgomes";
     repo = pname;
     rev = version;
-    sha256 = "1klf2dxd8rlq3n4b9m03lzwcsasn9vi6m3hzrjqhqnprhrnp0xmy";
+    sha256 = "sha256-iRxPCunbgU4kbTLBKNFS6IlTP/6jGoQfWx0TDqTXymE=";
   };
 
   propagatedBuildInputs = [
@@ -25,7 +27,10 @@ buildPythonPackage rec {
 
   # Project has no tests
   doCheck = false;
-  pythonImportsCheck = [ "pymediaroom" ];
+
+  pythonImportsCheck = [
+    "pymediaroom"
+  ];
 
   meta = with lib; {
     description = "Python Remote Control for Mediaroom STB";
