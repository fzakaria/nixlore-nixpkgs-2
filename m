From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/31] python310Packages.locationsharinglib: 4.2.0 -> 5.0.1
Date: Thu, 04 May 2023 00:41:23 +0000
Message-ID: <229780.patch.784fbf65a390@nixpkgs.nixlore.dev>
In-Reply-To: <229780@nixpkgs.nixlore.dev>
References: <229780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229780/commits/784fbf65a390e1c8c75d1e88f1642cfed48f8f3b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/costastf/locationsharinglib/blob/5.0.1/HISTORY.rst
---
 .../python-modules/locationsharinglib/default.nix        | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/locationsharinglib/default.nix b/pkgs/development/python-modules/locationsharinglib/default.nix
index bb5e4b7fa96d..001a0705dab5 100644
--- a/pkgs/development/python-modules/locationsharinglib/default.nix
+++ b/pkgs/development/python-modules/locationsharinglib/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "locationsharinglib";
-  version = "4.2.0";
+  version = "5.0.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-1Eu+gHhUDYbZPeLblizxKuHMQfy9DhrHTaEcDYnnuP8=";
+    hash = "sha256-KT/q1UIJ/DzGqz8T08MXG9UCstAcpDydM4Tkn33pruI=";
   };
 
   propagatedBuildInputs = [
@@ -40,8 +40,9 @@ buildPythonPackage rec {
     # Tests requirements want to pull in multiple modules which we don't need
     substituteInPlace setup.py \
       --replace "tests_require=test_requirements" "tests_require=[]"
-     substituteInPlace requirements.txt \
-       --replace "coloredlogs>=15.0.1" "coloredlogs"
+    substituteInPlace requirements.txt \
+      --replace "coloredlogs>=15.0.1" "coloredlogs" \
+      --replace "pytz>=2023.3" "pytz"
   '';
 
   checkPhase = ''
