From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 69/81] pythonPackages.txtorcon: switch to pytestCheckHook
Date: Sun, 07 Mar 2021 01:14:03 +0000
Message-ID: <115303.patch.d9aa51842f32@nixpkgs.nixlore.dev>
In-Reply-To: <115303@nixpkgs.nixlore.dev>
References: <115303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115303/commits/d9aa51842f32897c62a3b8bbda5bcce9b5773c2f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/txtorcon/default.nix       | 21 +++++++++----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/txtorcon/default.nix b/pkgs/development/python-modules/txtorcon/default.nix
index 01a7cd3d87ac..fa779d7ba3b5 100644
--- a/pkgs/development/python-modules/txtorcon/default.nix
+++ b/pkgs/development/python-modules/txtorcon/default.nix
@@ -1,30 +1,29 @@
 {lib, buildPythonPackage, fetchPypi, isPy3k, incremental, ipaddress, twisted
-, automat, zope_interface, idna, pyopenssl, service-identity, pytest, mock, lsof
+, automat, zope_interface, idna, pyopenssl, service-identity, pytestCheckHook, mock, lsof
 , GeoIP, isPy27}:
 
 buildPythonPackage rec {
   pname = "txtorcon";
   version = "20.0.0";
 
-  checkInputs = [ pytest mock lsof GeoIP ];
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0yipb41w2icbj50d3z1j92d8w6xhbqd1rnmd31vzb5k3g20x0b0j";
+  };
+
   propagatedBuildInputs = [
     incremental twisted automat zope_interface
     # extra dependencies required by twisted[tls]
     idna pyopenssl service-identity
   ] ++ lib.optionals (!isPy3k) [ ipaddress ];
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0yipb41w2icbj50d3z1j92d8w6xhbqd1rnmd31vzb5k3g20x0b0j";
-  };
+  checkInputs = [ pytestCheckHook mock lsof GeoIP ];
 
-  # zope.interface issue
-  doCheck = isPy3k;
   # Skip a failing test until fixed upstream:
   # https://github.com/meejah/txtorcon/issues/250
-  checkPhase = ''
-    pytest --ignore=test/test_util.py .
-  '';
+  disabledTestPaths = [
+    "test/test_util.py"
+  ];
 
   meta = {
     description = "Twisted-based Tor controller client, with state-tracking and configuration abstractions";
