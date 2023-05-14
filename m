From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.astropy: 5.2.1 -> 5.2.2
Date: Sun, 14 May 2023 09:25:07 +0000
Message-ID: <231817.patch.2f146ba846cf@nixpkgs.nixlore.dev>
In-Reply-To: <231817@nixpkgs.nixlore.dev>
References: <231817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231817/commits/2f146ba846cfab303031d33922817af16eeee64f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/astropy/default.nix          | 17 +++++------------
 1 file changed, 5 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/astropy/default.nix b/pkgs/development/python-modules/astropy/default.nix
index a222dbe92eca..09eaa92a6208 100644
--- a/pkgs/development/python-modules/astropy/default.nix
+++ b/pkgs/development/python-modules/astropy/default.nix
@@ -2,34 +2,27 @@
 , fetchPypi
 , buildPythonPackage
 , pythonOlder
-
-# build time
 , astropy-extension-helpers
 , astropy-helpers
 , cython
 , jinja2
 , setuptools-scm
-
-# runtime
 , numpy
 , packaging
 , pyerfa
 , pyyaml
 }:
 
-let
+buildPythonPackage rec {
   pname = "astropy";
-  version = "5.2.1";
-in
-buildPythonPackage {
-  inherit pname version;
+  version = "5.2.2";
   format = "pyproject";
 
-  disabled = pythonOlder "3.8"; # according to setup.cfg
+  disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-9q4noHf46oSQPvp2x5C5hWFzQaAISw0hw5H3o/MyrCM=";
+    hash = "sha256-5qnjRxa9pZRXiDU8Y/BkRyHuflRH0Wsc3LWMSKlrDZw=";
   };
 
   SETUPTOOLS_SCM_PRETEND_VERSION = version;
@@ -57,6 +50,6 @@ buildPythonPackage {
     homepage = "https://www.astropy.org";
     license = licenses.bsd3;
     platforms = platforms.all;
-    maintainers = [ maintainers.kentjames ];
+    maintainers = with maintainers; [ kentjames ];
   };
 }
