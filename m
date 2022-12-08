From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.py-vapid: disable on older Python releases
Date: Thu, 08 Dec 2022 21:10:14 +0000
Message-ID: <205189.patch.308f2df4d8e7@nixpkgs.nixlore.dev>
In-Reply-To: <205189@nixpkgs.nixlore.dev>
References: <205189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205189/commits/308f2df4d8e79fbc9b1ee06f1989ace35efb33f7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/py-vapid/default.nix       | 29 +++++++++++++++----
 1 file changed, 23 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/py-vapid/default.nix b/pkgs/development/python-modules/py-vapid/default.nix
index 2a5bd45fc9cd..725f9bd33358 100644
--- a/pkgs/development/python-modules/py-vapid/default.nix
+++ b/pkgs/development/python-modules/py-vapid/default.nix
@@ -1,24 +1,41 @@
-{ lib, buildPythonPackage, fetchPypi
-, flake8, mock, nose, pytest
+{ lib
+, buildPythonPackage
+, fetchPypi
+, flake8
+, mock
+, nose
+, pytest
 , cryptography
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "py-vapid";
   version = "1.9.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-BmSreJl0LvKyhzl6TUYe9pHtDML1hyBRKNjPYX/9uRk=";
+    hash = "sha256-BmSreJl0LvKyhzl6TUYe9pHtDML1hyBRKNjPYX/9uRk=";
   };
 
-  propagatedBuildInputs = [ cryptography ];
+  propagatedBuildInputs = [
+    cryptography
+  ];
 
-  checkInputs = [ flake8 mock nose pytest ];
+  checkInputs = [
+    flake8
+    mock
+    nose
+    pytest
+  ];
 
   meta = with lib; {
-    description = "VAPID is a voluntary standard for WebPush subscription providers";
+    description = "Library for VAPID header generation";
     homepage = "https://github.com/mozilla-services/vapid";
     license = licenses.mpl20;
+    maintainers = with maintainers; [ ];
   };
 }
