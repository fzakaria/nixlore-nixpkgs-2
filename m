From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] python310Packages.owslib: sort input alphabetically
Date: Tue, 21 Feb 2023 12:41:48 +0000
Message-ID: <217498.patch.088de16a21c3@nixpkgs.nixlore.dev>
In-Reply-To: <217498@nixpkgs.nixlore.dev>
References: <217498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217498/commits/088de16a21c3474b0d15dc4a1fa8b4fbe6739854
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/owslib/default.nix         | 25 ++++++++++++++++---
 1 file changed, 22 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/owslib/default.nix b/pkgs/development/python-modules/owslib/default.nix
index c37f4361f4b1..9ad4632b2a22 100644
--- a/pkgs/development/python-modules/owslib/default.nix
+++ b/pkgs/development/python-modules/owslib/default.nix
@@ -1,4 +1,14 @@
-{ lib, buildPythonPackage, fetchPypi, python-dateutil, requests, pytz, pyproj , pytest, pyyaml } :
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pyproj
+, pytest
+, python-dateutil
+, pytz
+, pyyaml
+, requests
+}:
+
 buildPythonPackage rec {
   pname = "OWSLib";
   version = "0.28.0";
@@ -14,8 +24,17 @@ buildPythonPackage rec {
       --replace 'pyproj ' 'pyproj #'
   '';
 
-  buildInputs = [ pytest ];
-  propagatedBuildInputs = [ python-dateutil pyproj pytz requests pyyaml ];
+  buildInputs = [
+    pytest
+  ];
+
+  propagatedBuildInputs = [
+    pyproj
+    python-dateutil
+    pytz
+    pyyaml
+    requests
+  ];
 
   # 'tests' dir not included in pypy distribution archive.
   doCheck = false;
