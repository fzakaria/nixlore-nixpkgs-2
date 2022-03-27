From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.gcovr: disable on older Python releases
Date: Sun, 27 Mar 2022 09:33:22 +0000
Message-ID: <165926.patch.418d109b060b@nixpkgs.nixlore.dev>
In-Reply-To: <165926@nixpkgs.nixlore.dev>
References: <165926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165926/commits/418d109b060b6b6642eb2a7db74f1b522e52fc6a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gcovr/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/gcovr/default.nix b/pkgs/development/python-modules/gcovr/default.nix
index 61579ceea34d..88fc47ad2a59 100644
--- a/pkgs/development/python-modules/gcovr/default.nix
+++ b/pkgs/development/python-modules/gcovr/default.nix
@@ -4,15 +4,19 @@
 , jinja2
 , lxml
 , pygments
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "gcovr";
   version = "5.1";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-d4CEQ1m/8LlsBBR9r/8l5uWF4FWFvVQjabvDd9ad4SE=";
+    hash = "sha256-d4CEQ1m/8LlsBBR9r/8l5uWF4FWFvVQjabvDd9ad4SE=";
   };
 
   propagatedBuildInputs = [
@@ -33,8 +37,9 @@ buildPythonPackage rec {
   ];
 
   meta = with lib; {
-    description = "A Python script for summarizing gcov data";
-    license = licenses.bsd0;
+    description = "Python script for summarizing gcov data";
     homepage = "https://www.gcovr.com/";
+    license = licenses.bsd0;
+    maintainers = with maintainers; [ ];
   };
 }
