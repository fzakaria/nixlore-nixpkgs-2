From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] treewide: mark python packages broken
Date: Wed, 04 Nov 2020 23:09:00 +0000
Message-ID: <102837.patch.87b50c25ba9f@nixpkgs.nixlore.dev>
In-Reply-To: <102837@nixpkgs.nixlore.dev>
References: <102837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102837/commits/87b50c25ba9f67c918353226fb202a75ea090e59
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/mumble/overlay.nix             | 1 +
 pkgs/applications/science/logic/petrinizer/default.nix      | 1 +
 pkgs/development/libraries/science/math/tensorflow/bin.nix  | 3 ++-
 pkgs/development/python-modules/JPype1/default.nix          | 1 +
 pkgs/development/python-modules/JayDeBeApi/default.nix      | 1 +
 pkgs/development/python-modules/cntk/default.nix            | 4 ++--
 pkgs/development/python-modules/consonance/default.nix      | 3 ++-
 pkgs/development/python-modules/ecpy/default.nix            | 1 +
 pkgs/development/python-modules/flask-migrate/default.nix   | 1 +
 pkgs/development/python-modules/graph_nets/default.nix      | 1 +
 pkgs/development/python-modules/impacket/default.nix        | 1 +
 pkgs/development/python-modules/locustio/default.nix        | 3 ++-
 pkgs/development/python-modules/msal-extensions/default.nix | 4 ++++
 pkgs/development/python-modules/mysqlclient/default.nix     | 3 ++-
 pkgs/development/python-modules/nbconflux/default.nix       | 3 ++-
 pkgs/development/python-modules/nixpkgs/default.nix         | 1 +
 .../python-modules/plaster-pastedeploy/default.nix          | 3 ++-
 pkgs/development/python-modules/premailer/default.nix       | 5 +++--
 .../python-modules/pushover-complete/default.nix            | 2 ++
 pkgs/development/python-modules/pytest-services/default.nix | 1 +
 pkgs/development/python-modules/python-axolotl/default.nix  | 3 ++-
 pkgs/development/python-modules/pythonmagick/default.nix    | 3 +--
 pkgs/development/python-modules/repoze_who/default.nix      | 2 ++
 pkgs/development/python-modules/scikits-odes/default.nix    | 1 +
 pkgs/development/python-modules/serpent/default.nix         | 3 +--
 pkgs/development/python-modules/shortuuid/default.nix       | 2 ++
 pkgs/development/python-modules/showit/default.nix          | 2 ++
 .../python-modules/sphinxcontrib-devhelp/default.nix        | 3 ++-
 .../python-modules/sphinxcontrib-openapi/default.nix        | 2 ++
 .../python-modules/sphinxcontrib-spelling/default.nix       | 6 +++++-
 pkgs/development/python-modules/sqlalchemy/default.nix      | 1 +
 pkgs/development/python-modules/sseclient/default.nix       | 3 ++-
 pkgs/development/python-modules/tarman/default.nix          | 2 +-
 pkgs/development/python-modules/tasklib/default.nix         | 3 ++-
 pkgs/development/python-modules/tensorflow/1/bin.nix        | 4 +---
 pkgs/development/python-modules/tensorflow/2/bin.nix        | 4 +---
 pkgs/development/python-modules/tifffile/default.nix        | 1 +
 pkgs/development/python-modules/tiros/default.nix           | 2 ++
 pkgs/development/python-modules/transaction/default.nix     | 2 ++
 pkgs/development/python-modules/update_checker/default.nix  | 3 ++-
 pkgs/development/python-modules/vmprof/default.nix          | 2 ++
 pkgs/development/python-modules/web/default.nix             | 1 +
 pkgs/development/python-modules/yattag/default.nix          | 3 ++-
 pkgs/development/python-modules/zc_lockfile/default.nix     | 2 ++
 pkgs/development/python-modules/zict/default.nix            | 3 ++-
 pkgs/development/python-modules/zope_copy/default.nix       | 2 ++
 pkgs/servers/mail/public-inbox/default.nix                  | 1 +
 pkgs/top-level/perl-packages.nix                            | 4 ++++
 pkgs/top-level/python-packages.nix                          | 3 ++-
 49 files changed, 86 insertions(+), 30 deletions(-)

diff --git a/pkgs/applications/networking/mumble/overlay.nix b/pkgs/applications/networking/mumble/overlay.nix
index babb3812bb92..e651723788e8 100644
--- a/pkgs/applications/networking/mumble/overlay.nix
+++ b/pkgs/applications/networking/mumble/overlay.nix
@@ -24,5 +24,6 @@ in stdenv.mkDerivation {
 
   meta = {
     platforms = stdenv.lib.platforms.linux;
+    broken = true;
   };
 }
diff --git a/pkgs/applications/science/logic/petrinizer/default.nix b/pkgs/applications/science/logic/petrinizer/default.nix
index d277e0e1521a..dc2048f6e107 100644
--- a/pkgs/applications/science/logic/petrinizer/default.nix
+++ b/pkgs/applications/science/logic/petrinizer/default.nix
@@ -28,4 +28,5 @@ mkDerivation rec {
   description = "Safety and Liveness Analysis of Petri Nets with SMT solvers";
   license = stdenv.lib.licenses.gpl3;
   maintainers = with stdenv.lib.maintainers; [ raskin ];
+  broken = true;
 }
diff --git a/pkgs/development/libraries/science/math/tensorflow/bin.nix b/pkgs/development/libraries/science/math/tensorflow/bin.nix
index dc0ca5da4cfa..9050a0df266a 100644
--- a/pkgs/development/libraries/science/math/tensorflow/bin.nix
+++ b/pkgs/development/libraries/science/math/tensorflow/bin.nix
@@ -10,7 +10,7 @@ let
 
   tfType = if cudaSupport then "gpu" else "cpu";
 
-  system = 
+  system =
     if      stdenv.isLinux  then "linux"
     else if stdenv.isDarwin then "darwin"
     else unavailable;
@@ -73,5 +73,6 @@ in stdenv.mkDerivation rec {
     license = licenses.asl20;
     platforms = [ "x86_64-linux" "x86_64-darwin" ];
     maintainers = with maintainers; [ basvandijk ];
+    broken = true;
   };
 }
diff --git a/pkgs/development/python-modules/JPype1/default.nix b/pkgs/development/python-modules/JPype1/default.nix
index 68afbb525c95..10a6d592cf98 100644
--- a/pkgs/development/python-modules/JPype1/default.nix
+++ b/pkgs/development/python-modules/JPype1/default.nix
@@ -27,5 +27,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/originell/jpype/";
     license = licenses.asl20;
     description = "A Python to Java bridge";
+    broken = true;
   };
 }
diff --git a/pkgs/development/python-modules/JayDeBeApi/default.nix b/pkgs/development/python-modules/JayDeBeApi/default.nix
index 0263b4b752d4..9a955c2a5726 100644
--- a/pkgs/development/python-modules/JayDeBeApi/default.nix
+++ b/pkgs/development/python-modules/JayDeBeApi/default.nix
@@ -21,5 +21,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/baztian/jaydebeapi";
     license = licenses.lgpl2;
     description = "Use JDBC database drivers from Python 2/3 or Jython with a DB-API";
+    broken = true;
   };
 }
diff --git a/pkgs/development/python-modules/cntk/default.nix b/pkgs/development/python-modules/cntk/default.nix
index ce388bb1d5d2..eb7130194dd1 100644
--- a/pkgs/development/python-modules/cntk/default.nix
+++ b/pkgs/development/python-modules/cntk/default.nix
@@ -55,7 +55,7 @@ buildPythonPackage {
 
   meta = {
     inherit (cntk.meta) homepage description license maintainers platforms;
-    # doesn't support Python 3.7
-    broken = lib.versionAtLeast python.version "3.7";
+    # doesn't support Python 3.7, 2.7
+    broken = true;
   };
 }
diff --git a/pkgs/development/python-modules/consonance/default.nix b/pkgs/development/python-modules/consonance/default.nix
index 3940686f18c7..beec18b5887f 100644
--- a/pkgs/development/python-modules/consonance/default.nix
+++ b/pkgs/development/python-modules/consonance/default.nix
@@ -1,10 +1,11 @@
 { buildPythonPackage, lib, fetchFromGitHub, pytest, dissononce, python-axolotl-curve25519
-, transitions, protobuf, nose
+, transitions, protobuf, nose, isPy27
 }:
 
 buildPythonPackage rec {
   pname = "consonance";
   version = "0.1.3";
+  disabled = isPy27;
 
   src = fetchFromGitHub {
     owner = "tgalal";
diff --git a/pkgs/development/python-modules/ecpy/default.nix b/pkgs/development/python-modules/ecpy/default.nix
index 153fcd08d25a..c902b3f4422d 100644
--- a/pkgs/development/python-modules/ecpy/default.nix
+++ b/pkgs/development/python-modules/ecpy/default.nix
@@ -3,6 +3,7 @@
 buildPythonPackage rec {
   pname = "ECPy";
   version = "1.2.3";
+  disabled = !isPy3k;
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/flask-migrate/default.nix b/pkgs/development/python-modules/flask-migrate/default.nix
index 24ed04437a03..56fa68c7b4c2 100644
--- a/pkgs/development/python-modules/flask-migrate/default.nix
+++ b/pkgs/development/python-modules/flask-migrate/default.nix
@@ -23,5 +23,6 @@ buildPythonPackage rec {
     description = "SQLAlchemy database migrations for Flask applications using Alembic";
     license = licenses.mit;
     homepage = "https://github.com/miguelgrinberg/Flask-Migrate";
+    broken = !isPy3k;
   };
 }
diff --git a/pkgs/development/python-modules/graph_nets/default.nix b/pkgs/development/python-modules/graph_nets/default.nix
index 4f7b8c52e9ee..5233dd059220 100644
--- a/pkgs/development/python-modules/graph_nets/default.nix
+++ b/pkgs/development/python-modules/graph_nets/default.nix
@@ -41,5 +41,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/deepmind/graph_nets";
     license = licenses.asl20;
     maintainers = with maintainers; [ timokau ];
+    broken = true;
   };
 }
diff --git a/pkgs/development/python-modules/impacket/default.nix b/pkgs/development/python-modules/impacket/default.nix
index e973175b26a0..ec1f1b461b8d 100644
--- a/pkgs/development/python-modules/impacket/default.nix
+++ b/pkgs/development/python-modules/impacket/default.nix
@@ -20,5 +20,6 @@ buildPythonPackage rec {
     # Modified Apache Software License, Version 1.1
     license = licenses.free;
     maintainers = with maintainers; [ peterhoeg ];
+    broken = !isPy3k;
   };
 }
diff --git a/pkgs/development/python-modules/locustio/default.nix b/pkgs/development/python-modules/locustio/default.nix
index 0b64fc39feb7..0ea4e9b4d11b 100644
--- a/pkgs/development/python-modules/locustio/default.nix
+++ b/pkgs/development/python-modules/locustio/default.nix
@@ -1,4 +1,4 @@
-{ buildPythonPackage, fetchFromGitHub, isPy38
+{ buildPythonPackage, fetchFromGitHub, isPy38, isPy3k
 , flask
 , gevent
 , mock
@@ -22,6 +22,7 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [ msgpack requests flask gevent pyzmq ];
+  doCheck = isPy3k;
   checkInputs = [ mock unittest2 ];
   # remove file which attempts to do GET request
   preCheck = ''
diff --git a/pkgs/development/python-modules/msal-extensions/default.nix b/pkgs/development/python-modules/msal-extensions/default.nix
index 6f3a8b89245c..323b7cb69d50 100644
--- a/pkgs/development/python-modules/msal-extensions/default.nix
+++ b/pkgs/development/python-modules/msal-extensions/default.nix
@@ -1,10 +1,12 @@
 { buildPythonPackage
 , fetchPypi
 , lib
+, isPy27
 
 # pythonPackages
 , msal
 , portalocker
+, pathlib2
 }:
 
 buildPythonPackage rec {
@@ -19,6 +21,8 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     msal
     portalocker
+  ] ++ lib.optionals isPy27 [
+    pathlib2
   ];
 
   # No tests found
diff --git a/pkgs/development/python-modules/mysqlclient/default.nix b/pkgs/development/python-modules/mysqlclient/default.nix
index 0d4aa5423256..f245a9badb38 100644
--- a/pkgs/development/python-modules/mysqlclient/default.nix
+++ b/pkgs/development/python-modules/mysqlclient/default.nix
@@ -1,8 +1,9 @@
-{ stdenv, buildPythonPackage, fetchPypi, libmysqlclient }:
+{ stdenv, buildPythonPackage, isPy27, fetchPypi, libmysqlclient }:
 
 buildPythonPackage rec {
   pname = "mysqlclient";
   version = "2.0.1";
+  disabled = isPy27;
 
   nativeBuildInputs = [
     libmysqlclient
diff --git a/pkgs/development/python-modules/nbconflux/default.nix b/pkgs/development/python-modules/nbconflux/default.nix
index e86119036b5c..f563b4f030c8 100644
--- a/pkgs/development/python-modules/nbconflux/default.nix
+++ b/pkgs/development/python-modules/nbconflux/default.nix
@@ -1,8 +1,9 @@
-{ lib, buildPythonPackage, fetchFromGitHub, nbconvert, pytest, requests, responses }:
+{ lib, buildPythonPackage, isPy27, fetchFromGitHub, nbconvert, pytest, requests, responses }:
 
 buildPythonPackage rec {
   pname = "nbconflux";
   version = "0.7.0";
+  disabled = isPy27;
 
   src = fetchFromGitHub {
     owner = "Valassis-Digital-Media";
diff --git a/pkgs/development/python-modules/nixpkgs/default.nix b/pkgs/development/python-modules/nixpkgs/default.nix
index 7df6d72c55c4..769292c7de73 100644
--- a/pkgs/development/python-modules/nixpkgs/default.nix
+++ b/pkgs/development/python-modules/nixpkgs/default.nix
@@ -24,6 +24,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/t184256/nixpkgs-python-importer";
     license = licenses.mit;
     maintainers = with maintainers; [ t184256 ];
+    broken = true;
   };
 
 }
diff --git a/pkgs/development/python-modules/plaster-pastedeploy/default.nix b/pkgs/development/python-modules/plaster-pastedeploy/default.nix
index 262bdceb5db7..2c2ac200577a 100644
--- a/pkgs/development/python-modules/plaster-pastedeploy/default.nix
+++ b/pkgs/development/python-modules/plaster-pastedeploy/default.nix
@@ -1,4 +1,4 @@
-{ buildPythonPackage, fetchPypi, fetchpatch
+{ buildPythonPackage, fetchPypi, fetchpatch, isPy27
 , plaster, PasteDeploy
 , pytest, pytestcov
 }:
@@ -6,6 +6,7 @@
 buildPythonPackage rec {
   pname = "plaster_pastedeploy";
   version = "0.6";
+  disabled = isPy27;
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/premailer/default.nix b/pkgs/development/python-modules/premailer/default.nix
index ec0e959c7a5c..6df9f059ca33 100644
--- a/pkgs/development/python-modules/premailer/default.nix
+++ b/pkgs/development/python-modules/premailer/default.nix
@@ -1,10 +1,11 @@
-{ lib, buildPythonPackage, fetchPypi,
-  cssselect, cssutils, lxml, mock, nose, requests, cachetools
+{ lib, buildPythonPackage, fetchPypi, isPy27
+, cssselect, cssutils, lxml, mock, nose, requests, cachetools
 }:
 
 buildPythonPackage rec {
   pname = "premailer";
   version = "3.7.0";
+  disabled = isPy27;
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/pushover-complete/default.nix b/pkgs/development/python-modules/pushover-complete/default.nix
index e588ae9f796e..33769af319d6 100644
--- a/pkgs/development/python-modules/pushover-complete/default.nix
+++ b/pkgs/development/python-modules/pushover-complete/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, isPy27
 , requests
 , six
 , tox
@@ -11,6 +12,7 @@
 buildPythonPackage rec {
   pname = "pushover-complete";
   version = "1.1.1";
+  disabled = isPy27;
 
   src = fetchPypi {
     pname = "pushover_complete";
diff --git a/pkgs/development/python-modules/pytest-services/default.nix b/pkgs/development/python-modules/pytest-services/default.nix
index 93b60ecbe415..e2ce8d5068bd 100644
--- a/pkgs/development/python-modules/pytest-services/default.nix
+++ b/pkgs/development/python-modules/pytest-services/default.nix
@@ -12,6 +12,7 @@
 buildPythonPackage rec {
   pname = "pytest-services";
   version = "2.1.0";
+  disabled = !isPy3k;
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/python-axolotl/default.nix b/pkgs/development/python-modules/python-axolotl/default.nix
index 3b55811f4e47..972eb1c517eb 100644
--- a/pkgs/development/python-modules/python-axolotl/default.nix
+++ b/pkgs/development/python-modules/python-axolotl/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchPypi, cryptography, python-axolotl-curve25519, protobuf }:
+{ lib, buildPythonPackage, fetchPypi, isPy3k, cryptography, python-axolotl-curve25519, protobuf }:
 
 buildPythonPackage rec {
   pname = "python-axolotl";
@@ -10,6 +10,7 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [ cryptography python-axolotl-curve25519 protobuf ];
+  doCheck = isPy3k;
 
   meta = with lib; {
     homepage = "https://github.com/tgalal/python-axolotl";
diff --git a/pkgs/development/python-modules/pythonmagick/default.nix b/pkgs/development/python-modules/pythonmagick/default.nix
index a647fa1005bc..f9c32b1f5d60 100644
--- a/pkgs/development/python-modules/pythonmagick/default.nix
+++ b/pkgs/development/python-modules/pythonmagick/default.nix
@@ -33,11 +33,10 @@ buildPythonPackage rec {
     "PythonMagick"
   ];
 
-  disabled = isPy3k;
-
   meta = with lib; {
     homepage = "http://www.imagemagick.org/script/api.php";
     license = licenses.imagemagick;
     description = "PythonMagick provides object oriented bindings for the ImageMagick Library.";
+    broken = true;
   };
 }
diff --git a/pkgs/development/python-modules/repoze_who/default.nix b/pkgs/development/python-modules/repoze_who/default.nix
index 7f4a89f3d24e..7dbdd3163690 100644
--- a/pkgs/development/python-modules/repoze_who/default.nix
+++ b/pkgs/development/python-modules/repoze_who/default.nix
@@ -1,6 +1,7 @@
 { stdenv
 , buildPythonPackage
 , fetchPypi
+, isPy27
 , zope_interface
 , webob
 }:
@@ -8,6 +9,7 @@
 buildPythonPackage rec {
   pname = "repoze.who";
   version = "2.4";
+  disabled = isPy27;
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/scikits-odes/default.nix b/pkgs/development/python-modules/scikits-odes/default.nix
index 7927da30c892..385383d87516 100644
--- a/pkgs/development/python-modules/scikits-odes/default.nix
+++ b/pkgs/development/python-modules/scikits-odes/default.nix
@@ -17,6 +17,7 @@
 buildPythonPackage rec {
   pname = "scikits.odes";
   version = "2.6.1";
+  disabled = !isPy3k;
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/serpent/default.nix b/pkgs/development/python-modules/serpent/default.nix
index cfb734e54759..f3b9c5edd55d 100644
--- a/pkgs/development/python-modules/serpent/default.nix
+++ b/pkgs/development/python-modules/serpent/default.nix
@@ -12,14 +12,13 @@
 buildPythonPackage rec {
   pname = "serpent";
   version = "1.30.2";
+  disabled = isPy27;
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "72753820246a7d8486e8b385353e3bbf769abfceec2e850fa527a288b084ff7a";
   };
 
-  propagatedBuildInputs = lib.optionals isPy27 [ enum34 ];
-
   checkInputs = [ attrs pytz ];
   checkPhase = ''
     ${python.interpreter} setup.py test
diff --git a/pkgs/development/python-modules/shortuuid/default.nix b/pkgs/development/python-modules/shortuuid/default.nix
index 4798bc4ff7e6..47d93c236fae 100644
--- a/pkgs/development/python-modules/shortuuid/default.nix
+++ b/pkgs/development/python-modules/shortuuid/default.nix
@@ -1,12 +1,14 @@
 { stdenv
 , buildPythonPackage
 , fetchPypi
+, isPy27
 , pep8
 }:
 
 buildPythonPackage rec {
   pname = "shortuuid";
   version = "1.0.1";
+  disabled = isPy27;
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/showit/default.nix b/pkgs/development/python-modules/showit/default.nix
index 0cc379161324..a471c02e7a75 100644
--- a/pkgs/development/python-modules/showit/default.nix
+++ b/pkgs/development/python-modules/showit/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
+, isPy27
 , numpy
 , matplotlib
 , pytest
@@ -9,6 +10,7 @@
 buildPythonPackage rec {
   pname = "showit";
   version = "1.1.4";
+  disabled = isPy27;
 
   src = fetchFromGitHub {
     owner = "freeman-lab";
diff --git a/pkgs/development/python-modules/sphinxcontrib-devhelp/default.nix b/pkgs/development/python-modules/sphinxcontrib-devhelp/default.nix
index 01d34dd0ae62..d2999670300f 100644
--- a/pkgs/development/python-modules/sphinxcontrib-devhelp/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-devhelp/default.nix
@@ -1,18 +1,19 @@
 { stdenv
 , buildPythonPackage
 , fetchPypi
+, isPy27
 }:
 
 buildPythonPackage rec {
   pname = "sphinxcontrib-devhelp";
   version = "1.0.2";
+  disabled = isPy27;
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "ff7f1afa7b9642e7060379360a67e9c41e8f3121f2ce9164266f61b9f4b338e4";
   };
 
-
   # Check is disabled due to circular dependency of sphinx
   doCheck = false;
 
diff --git a/pkgs/development/python-modules/sphinxcontrib-openapi/default.nix b/pkgs/development/python-modules/sphinxcontrib-openapi/default.nix
index d3e9f30f50a8..bd62d2ef4f8f 100644
--- a/pkgs/development/python-modules/sphinxcontrib-openapi/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-openapi/default.nix
@@ -1,6 +1,7 @@
 { stdenv
 , buildPythonPackage
 , fetchPypi
+, isPy27
 , setuptools_scm
 , m2r
 , pyyaml
@@ -11,6 +12,7 @@
 buildPythonPackage rec {
   pname = "sphinxcontrib-openapi";
   version = "0.7.0";
+  disabled = isPy27;
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/sphinxcontrib-spelling/default.nix b/pkgs/development/python-modules/sphinxcontrib-spelling/default.nix
index 0dc7297be69c..5cf33993f5d2 100644
--- a/pkgs/development/python-modules/sphinxcontrib-spelling/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-spelling/default.nix
@@ -1,7 +1,10 @@
 { stdenv
+, lib
 , buildPythonPackage
 , fetchPypi
+, pythonOlder
 , sphinx
+, importlib-metadata
 , pyenchant
 , pbr
 }:
@@ -15,7 +18,8 @@ buildPythonPackage rec {
     sha256 = "c8250ff02e6033c3aeabc41e91dc185168fecefb0c5722aaa3e2055a829e1e4c";
   };
 
-  propagatedBuildInputs = [ sphinx pyenchant pbr ];
+  propagatedBuildInputs = [ sphinx pyenchant pbr ]
+    ++ lib.optionals (pythonOlder "3.8") [ importlib-metadata ];
 
   # No tests included
   doCheck = false;
diff --git a/pkgs/development/python-modules/sqlalchemy/default.nix b/pkgs/development/python-modules/sqlalchemy/default.nix
index a4cb3bd6d734..3164de834b66 100644
--- a/pkgs/development/python-modules/sqlalchemy/default.nix
+++ b/pkgs/development/python-modules/sqlalchemy/default.nix
@@ -7,6 +7,7 @@
 buildPythonPackage rec {
   pname = "SQLAlchemy";
   version = "1.3.19";
+  #disabled = !isPy3k;
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/sseclient/default.nix b/pkgs/development/python-modules/sseclient/default.nix
index 8ba678ed5757..31e978b13f0c 100644
--- a/pkgs/development/python-modules/sseclient/default.nix
+++ b/pkgs/development/python-modules/sseclient/default.nix
@@ -1,10 +1,11 @@
-{ stdenv, buildPythonPackage, fetchPypi
+{ stdenv, buildPythonPackage, fetchPypi, isPy27
 , requests, six
 , backports_unittest-mock, pytestCheckHook, pytestrunner }:
 
 buildPythonPackage rec {
   pname = "sseclient";
   version = "0.0.26";
+  disabled = isPy27;
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/tarman/default.nix b/pkgs/development/python-modules/tarman/default.nix
index f2a503cb55d8..9cbf66b32299 100644
--- a/pkgs/development/python-modules/tarman/default.nix
+++ b/pkgs/development/python-modules/tarman/default.nix
@@ -11,7 +11,6 @@
 buildPythonPackage rec {
   version = "0.1.3";
   pname = "tarman";
-
   disabled = isPy3k;
 
   src = fetchPypi {
@@ -29,6 +28,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/matejc/tarman";
     description = "Archive manager with curses interface";
     license = licenses.bsd0;
+    broken = true; # doesn't unpack correctly
   };
 
 }
diff --git a/pkgs/development/python-modules/tasklib/default.nix b/pkgs/development/python-modules/tasklib/default.nix
index 1f204aecf141..48d76e63293c 100644
--- a/pkgs/development/python-modules/tasklib/default.nix
+++ b/pkgs/development/python-modules/tasklib/default.nix
@@ -1,4 +1,4 @@
-{ lib, pythonPackages, taskwarrior, writeShellScriptBin }:
+{ lib, pythonPackages, taskwarrior, writeShellScriptBin, isPy27 }:
 
 with pythonPackages;
 
@@ -9,6 +9,7 @@ wsl_stub = writeShellScriptBin "wsl" "true";
 in buildPythonPackage rec {
   pname = "tasklib";
   version = "2.2.0";
+  disabled = isPy27;
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/tensorflow/1/bin.nix b/pkgs/development/python-modules/tensorflow/1/bin.nix
index 9bd2bc78437a..dd04185f6f51 100644
--- a/pkgs/development/python-modules/tensorflow/1/bin.nix
+++ b/pkgs/development/python-modules/tensorflow/1/bin.nix
@@ -114,8 +114,6 @@ in buildPythonPackage {
     license = licenses.asl20;
     maintainers = with maintainers; [ jyp abbradar ];
     platforms = [ "x86_64-linux" "x86_64-darwin" ];
-    # Python 2.7 build uses different string encoding.
-    # See https://github.com/NixOS/nixpkgs/pull/37044#issuecomment-373452253
-    broken = stdenv.isDarwin && !isPy3k;
+    broken = true;
   };
 }
diff --git a/pkgs/development/python-modules/tensorflow/2/bin.nix b/pkgs/development/python-modules/tensorflow/2/bin.nix
index acb5f473ec9d..ce29248fc778 100644
--- a/pkgs/development/python-modules/tensorflow/2/bin.nix
+++ b/pkgs/development/python-modules/tensorflow/2/bin.nix
@@ -180,8 +180,6 @@ in buildPythonPackage {
     license = licenses.asl20;
     maintainers = with maintainers; [ jyp abbradar cdepillabout ];
     platforms = [ "x86_64-linux" "x86_64-darwin" ];
-    # Python 2.7 build uses different string encoding.
-    # See https://github.com/NixOS/nixpkgs/pull/37044#issuecomment-373452253
-    broken = stdenv.isDarwin && !isPy3k;
+    broken = true;
   };
 }
diff --git a/pkgs/development/python-modules/tifffile/default.nix b/pkgs/development/python-modules/tifffile/default.nix
index 77187f42b5e4..11a9b0630ebb 100644
--- a/pkgs/development/python-modules/tifffile/default.nix
+++ b/pkgs/development/python-modules/tifffile/default.nix
@@ -14,6 +14,7 @@
 buildPythonPackage rec {
   pname = "tifffile";
   version = "2020.8.25";
+  disabled = isPy27;
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/tiros/default.nix b/pkgs/development/python-modules/tiros/default.nix
index edc4bbdebb13..0426bf872304 100644
--- a/pkgs/development/python-modules/tiros/default.nix
+++ b/pkgs/development/python-modules/tiros/default.nix
@@ -17,4 +17,6 @@ buildPythonPackage rec {
   '';
 
   propagatedBuildInputs = [ semantic-version boto3 flask docutils requests ];
+
+  meta.broken = true;
 }
diff --git a/pkgs/development/python-modules/transaction/default.nix b/pkgs/development/python-modules/transaction/default.nix
index 887c46863362..175a1e24c952 100644
--- a/pkgs/development/python-modules/transaction/default.nix
+++ b/pkgs/development/python-modules/transaction/default.nix
@@ -1,5 +1,6 @@
 { stdenv
 , fetchPypi
+, isPy27
 , buildPythonPackage
 , zope_interface
 , mock
@@ -9,6 +10,7 @@
 buildPythonPackage rec {
   pname = "transaction";
   version = "3.0.0";
+  disabled = isPy27;
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/update_checker/default.nix b/pkgs/development/python-modules/update_checker/default.nix
index fd3d0b02b630..af381c3e6c0a 100644
--- a/pkgs/development/python-modules/update_checker/default.nix
+++ b/pkgs/development/python-modules/update_checker/default.nix
@@ -1,8 +1,9 @@
-{ stdenv, buildPythonPackage, fetchPypi, requests}:
+{ stdenv, buildPythonPackage, fetchPypi, isPy27, requests}:
 
 buildPythonPackage rec {
   pname = "update_checker";
   version = "0.18.0";
+  disabled = isPy27;
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/vmprof/default.nix b/pkgs/development/python-modules/vmprof/default.nix
index 149efb753e20..454ee838b7a6 100644
--- a/pkgs/development/python-modules/vmprof/default.nix
+++ b/pkgs/development/python-modules/vmprof/default.nix
@@ -1,6 +1,7 @@
 { stdenv
 , buildPythonPackage
 , fetchPypi
+, isPy27
 , colorama
 , libunwind
 , pytz
@@ -28,5 +29,6 @@ buildPythonPackage rec {
     description = "A vmprof client";
     license = licenses.mit;
     homepage = "https://vmprof.readthedocs.org/";
+    broken = isPy27;
   };
 }
diff --git a/pkgs/development/python-modules/web/default.nix b/pkgs/development/python-modules/web/default.nix
index bf21d7ed5c36..463584fd5b36 100644
--- a/pkgs/development/python-modules/web/default.nix
+++ b/pkgs/development/python-modules/web/default.nix
@@ -23,6 +23,7 @@ buildPythonPackage rec {
     homepage = "https://webpy.org/";
     license = licenses.publicDomain;
     maintainers = with maintainers; [ layus ];
+    broken = true;
   };
 
 }
diff --git a/pkgs/development/python-modules/yattag/default.nix b/pkgs/development/python-modules/yattag/default.nix
index 211a4b60c813..86ff92e45aca 100644
--- a/pkgs/development/python-modules/yattag/default.nix
+++ b/pkgs/development/python-modules/yattag/default.nix
@@ -1,8 +1,9 @@
-{ lib, buildPythonPackage, fetchPypi }:
+{ lib, buildPythonPackage, fetchPypi, isPy27 }:
 
 buildPythonPackage rec {
   pname = "yattag";
   version = "1.14.0";
+  disabled = isPy27;
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/zc_lockfile/default.nix b/pkgs/development/python-modules/zc_lockfile/default.nix
index 18fc7bcf5115..e49528d97304 100644
--- a/pkgs/development/python-modules/zc_lockfile/default.nix
+++ b/pkgs/development/python-modules/zc_lockfile/default.nix
@@ -1,5 +1,6 @@
 { buildPythonPackage
 , fetchPypi
+, isPy27
 , mock
 , zope_testing
 , stdenv
@@ -22,5 +23,6 @@ buildPythonPackage rec {
     homepage =  "https://www.python.org/pypi/zc.lockfile";
     license = licenses.zpl20;
     maintainers = with maintainers; [ goibhniu ];
+    broken = isPy27;
   };
 }
diff --git a/pkgs/development/python-modules/zict/default.nix b/pkgs/development/python-modules/zict/default.nix
index 0aa379322ee6..92fd77ed76fb 100644
--- a/pkgs/development/python-modules/zict/default.nix
+++ b/pkgs/development/python-modules/zict/default.nix
@@ -1,9 +1,10 @@
-{ stdenv, buildPythonPackage, fetchPypi
+{ stdenv, buildPythonPackage, fetchPypi, isPy27
 , pytest, heapdict }:
 
 buildPythonPackage rec {
   pname = "zict";
   version = "2.0.0";
+  disabled = isPy27;
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/zope_copy/default.nix b/pkgs/development/python-modules/zope_copy/default.nix
index 4d6e740278e8..a81a64090186 100644
--- a/pkgs/development/python-modules/zope_copy/default.nix
+++ b/pkgs/development/python-modules/zope_copy/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, isPy27
 , zope_interface
 , zope_location
 , zope_schema
@@ -26,5 +27,6 @@ buildPythonPackage rec {
 
   meta = {
     maintainers = with lib.maintainers; [ domenkozar ];
+    broken = isPy27;
   };
 }
diff --git a/pkgs/servers/mail/public-inbox/default.nix b/pkgs/servers/mail/public-inbox/default.nix
index affcb0e8b237..31d8bc745a65 100644
--- a/pkgs/servers/mail/public-inbox/default.nix
+++ b/pkgs/servers/mail/public-inbox/default.nix
@@ -70,5 +70,6 @@ buildPerlPackage rec {
     license = licenses.agpl3Plus;
     maintainers = with maintainers; [ qyliss ];
     platforms = platforms.all;
+    broken = true;
   };
 }
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index ab98fec2fd1d..e47979590c8d 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -11727,6 +11727,7 @@ let
 
      meta = {
        license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+       broken = stdenv.lib.versionOlder perl.version "5.32.0";
      };
   };
 
@@ -11851,6 +11852,9 @@ let
     };
     propagatedBuildInputs = [ MathLibm constant-defer ];
     buildInputs = [ DataFloat MathBigIntLite NumberFraction ];
+    meta = {
+      broken = stdenv.lib.versionOlder perl.version "5.32.0";
+    };
   };
 
   MathPrimeUtil = buildPerlPackage {
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4e6bd7090785..219778b26649 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -324,7 +324,8 @@ in {
 
   appdirs = callPackage ../development/python-modules/appdirs { };
 
-  appleseed = disabledIf isPy3k (toPythonModule (pkgs.appleseed.override { inherit (self) python; }));
+  # currently fails in all python versions
+  appleseed = disabledIf true (toPythonModule (pkgs.appleseed.override { inherit (self) python; }));
 
   application = callPackage ../development/python-modules/application { };
 
