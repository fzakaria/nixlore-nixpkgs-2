From: "sophrosyne97" <joshuaortiz@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] etesync: remove
Date: Mon, 16 Aug 2021 18:54:12 +0000
Message-ID: <134343.patch.2f6766046209@nixpkgs.nixlore.dev>
In-Reply-To: <134343@nixpkgs.nixlore.dev>
References: <134343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134343/commits/2f676604620941c7c623c5027ec62b8d957ebe5f
X-GitHub-Login: sophrosyne97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/misc/etesync-dav/default.nix |  6 +-
 .../applications/misc/etesync-dav/etesync.nix | 55 +++++++++++++++++++
 .../python-modules/etesync/default.nix        | 55 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 5 files changed, 61 insertions(+), 58 deletions(-)
 create mode 100644 pkgs/applications/misc/etesync-dav/etesync.nix
 delete mode 100644 pkgs/development/python-modules/etesync/default.nix

diff --git a/pkgs/applications/misc/etesync-dav/default.nix b/pkgs/applications/misc/etesync-dav/default.nix
index 3acb493c1c04..451167f5d39b 100644
--- a/pkgs/applications/misc/etesync-dav/default.nix
+++ b/pkgs/applications/misc/etesync-dav/default.nix
@@ -1,6 +1,10 @@
 { lib, stdenv, python3Packages, radicale3 }:
 
-python3Packages.buildPythonApplication rec {
+with python3Packages;
+
+let
+  etesync = callPackage ./etesync.nix { };
+in python3Packages.buildPythonApplication rec {
   pname = "etesync-dav";
   version = "0.30.8";
 
diff --git a/pkgs/applications/misc/etesync-dav/etesync.nix b/pkgs/applications/misc/etesync-dav/etesync.nix
new file mode 100644
index 000000000000..ee81ead97c3a
--- /dev/null
+++ b/pkgs/applications/misc/etesync-dav/etesync.nix
@@ -0,0 +1,55 @@
+{ lib, buildPythonPackage, fetchPypi, isPy27,
+  appdirs, asn1crypto, cffi, cryptography, furl, idna, orderedmultidict,
+  packaging, peewee, py, pyasn1, pycparser, pyparsing, pyscrypt,
+  python-dateutil, pytz, requests, six, vobject,
+  pytest
+}:
+
+buildPythonPackage rec {
+  pname = "etesync";
+  version = "0.12.1";
+  disabled = isPy27;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "f20f7e9922ee789c4b71379676ebfe656b675913fe524f2ee722e1b9ef4e5197";
+  };
+
+  propagatedBuildInputs = [
+    appdirs
+    asn1crypto
+    cffi
+    cryptography
+    furl
+    idna
+    orderedmultidict
+    packaging
+    peewee
+    py
+    pyasn1
+    pycparser
+    pyparsing
+    pyscrypt
+    python-dateutil
+    pytz
+    requests
+    six
+    vobject
+  ];
+
+  checkInputs = [
+    pytest
+  ];
+
+  checkPhase = ''
+    pytest tests/test_collections.py
+    pytest tests/test_crypto.py
+  '';
+
+  meta = with lib; {
+    homepage = "https://www.etesync.com/";
+    description = "A python API to interact with an EteSync server.";
+    license = licenses.lgpl3;
+    maintainers = with maintainers; [ valodim ];
+  };
+}
diff --git a/pkgs/development/python-modules/etesync/default.nix b/pkgs/development/python-modules/etesync/default.nix
deleted file mode 100644
index ee81ead97c3a..000000000000
--- a/pkgs/development/python-modules/etesync/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{ lib, buildPythonPackage, fetchPypi, isPy27,
-  appdirs, asn1crypto, cffi, cryptography, furl, idna, orderedmultidict,
-  packaging, peewee, py, pyasn1, pycparser, pyparsing, pyscrypt,
-  python-dateutil, pytz, requests, six, vobject,
-  pytest
-}:
-
-buildPythonPackage rec {
-  pname = "etesync";
-  version = "0.12.1";
-  disabled = isPy27;
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "f20f7e9922ee789c4b71379676ebfe656b675913fe524f2ee722e1b9ef4e5197";
-  };
-
-  propagatedBuildInputs = [
-    appdirs
-    asn1crypto
-    cffi
-    cryptography
-    furl
-    idna
-    orderedmultidict
-    packaging
-    peewee
-    py
-    pyasn1
-    pycparser
-    pyparsing
-    pyscrypt
-    python-dateutil
-    pytz
-    requests
-    six
-    vobject
-  ];
-
-  checkInputs = [
-    pytest
-  ];
-
-  checkPhase = ''
-    pytest tests/test_collections.py
-    pytest tests/test_crypto.py
-  '';
-
-  meta = with lib; {
-    homepage = "https://www.etesync.com/";
-    description = "A python API to interact with an EteSync server.";
-    license = licenses.lgpl3;
-    maintainers = with maintainers; [ valodim ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 5a16b3c9e552..431bcdc5e997 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -212,6 +212,7 @@ mapAliases ({
   esniper = throw "esniper has been removed because upstream no longer maintains it (and it no longer works)"; # added 2021-04-12
   evolution_data_server = evolution-data-server; # added 2018-02-25
   etcdctl = etcd; # added 2018-04-25
+  etesync = throw "etesync is now known as etebase, and only exists as a legacy dependency for etesync-dav"; # added 2021-08-16
   exfat-utils = exfat;                  # 2015-09-11
   facette = throw "facette has been removed."; # added 2020-01-06
   fast-neural-doodle = throw "fast-neural-doodle has been removed, as the upstream project has been abandoned"; # added 2020-03-28
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e705d5093201..0a768078cb97 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2372,8 +2372,6 @@ in {
 
   etebase-server = callPackage ../servers/etebase { };
 
-  etesync = callPackage ../development/python-modules/etesync { };
-
   eth-hash = callPackage ../development/python-modules/eth-hash { };
 
   eth-typing = callPackage ../development/python-modules/eth-typing { };
