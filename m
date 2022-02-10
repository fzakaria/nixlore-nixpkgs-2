From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sslyze: relax pydantic constraint
Date: Thu, 10 Feb 2022 10:36:24 +0000
Message-ID: <158943.patch.600305687831@nixpkgs.nixlore.dev>
In-Reply-To: <158943@nixpkgs.nixlore.dev>
References: <158943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158943/commits/600305687831c2066f60378d03f8361eccbef6ce
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sslyze/default.nix         | 27 +++++++++++--------
 1 file changed, 16 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/sslyze/default.nix b/pkgs/development/python-modules/sslyze/default.nix
index 587572646abc..3c2ff5ccf41a 100644
--- a/pkgs/development/python-modules/sslyze/default.nix
+++ b/pkgs/development/python-modules/sslyze/default.nix
@@ -17,6 +17,8 @@
 buildPythonPackage rec {
   pname = "sslyze";
   version = "5.0.0";
+  format = "setuptools";
+
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
@@ -26,16 +28,24 @@ buildPythonPackage rec {
     hash = "sha256-7kUriEMHcGCXKs42KVWxXvM+JEEWf/8tnuoGujHbqHY=";
   };
 
-  patchPhase = ''
-    substituteInPlace setup.py \
-      --replace "cryptography>=2.6,<36.0.0" "cryptography>=2.6"
-  '';
+  propagatedBuildInputs = [
+    cryptography
+    nassl
+    pydantic
+    tls-parser
+  ];
 
   checkInputs = [
     pytestCheckHook
     faker
   ];
 
+  patchPhase = ''
+    substituteInPlace setup.py \
+      --replace "cryptography>=2.6,<36.0.0" "cryptography>=2.6" \
+      --replace "pydantic>=1.7,<1.9" "pydantic>=1.7"
+  '';
+
   # Most of the tests are online; hence, applicable tests are listed
   # explicitly here
   pytestFlagsArray = [
@@ -94,13 +104,8 @@ buildPythonPackage rec {
     popd
   '';
 
-  pythonImportsCheck = [ "sslyze" ];
-
-  propagatedBuildInputs = [
-    cryptography
-    nassl
-    pydantic
-    tls-parser
+  pythonImportsCheck = [
+    "sslyze"
   ];
 
   meta = with lib; {
