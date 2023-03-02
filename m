From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] python310Packages.wsme: Normalize attribute, pname, dirname
Date: Thu, 02 Mar 2023 13:34:50 +0000
Message-ID: <219173.patch.0347d27afa4e@nixpkgs.nixlore.dev>
In-Reply-To: <219173@nixpkgs.nixlore.dev>
References: <219173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219173/commits/0347d27afa4e39511a48ac5b4e5aa91d4f1fa539
X-GitHub-Login: loicreynier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/WSME/default.nix           | 67 ------------------
 .../python-modules/wsme/default.nix           | 68 +++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 70 insertions(+), 68 deletions(-)
 delete mode 100644 pkgs/development/python-modules/WSME/default.nix
 create mode 100644 pkgs/development/python-modules/wsme/default.nix

diff --git a/pkgs/development/python-modules/WSME/default.nix b/pkgs/development/python-modules/WSME/default.nix
deleted file mode 100644
index a88b843a6152..000000000000
--- a/pkgs/development/python-modules/WSME/default.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, pythonAtLeast
-, pbr
-, six
-, simplegeneric
-, netaddr
-, pytz
-, webob
-# Test inputs
-, cherrypy
-, flask
-, flask-restful
-, glibcLocales
-, nose
-, pecan
-, sphinx
-, transaction
-, webtest
-}:
-
-buildPythonPackage rec {
-  pname = "WSME";
-  version = "0.11.0";
-
-  disabled = pythonAtLeast "3.9";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "bd2dfc715bedcc8f4649611bc0c8a238f483dc01cff7102bc1efa6bea207b64b";
-  };
-
-  nativeBuildInputs = [ pbr ];
-
-  propagatedBuildInputs = [
-    netaddr
-    pytz
-    simplegeneric
-    six
-    webob
-  ];
-
-  nativeCheckInputs = [
-    nose
-    cherrypy
-    flask
-    flask-restful
-    glibcLocales
-    pecan
-    sphinx
-    transaction
-    webtest
-  ];
-
-  # from tox.ini, tests don't work with pytest
-  checkPhase = ''
-    nosetests wsme/tests tests/pecantest tests/test_sphinxext.py tests/test_flask.py --verbose
-  '';
-
-  meta = with lib; {
-    description = "Simplify the writing of REST APIs, and extend them with additional protocols";
-    homepage = "https://pythonhosted.org/WSME/";
-    changelog = "https://pythonhosted.org/WSME/changes.html";
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/development/python-modules/wsme/default.nix b/pkgs/development/python-modules/wsme/default.nix
new file mode 100644
index 000000000000..a818b3baf4b4
--- /dev/null
+++ b/pkgs/development/python-modules/wsme/default.nix
@@ -0,0 +1,68 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pythonAtLeast
+, pbr
+, six
+, simplegeneric
+, netaddr
+, pytz
+, webob
+# Test inputs
+, cherrypy
+, flask
+, flask-restful
+, glibcLocales
+, nose
+, pecan
+, sphinx
+, transaction
+, webtest
+}:
+
+buildPythonPackage rec {
+  pname = "wsme";
+  version = "0.11.0";
+
+  disabled = pythonAtLeast "3.9";
+
+  src = fetchPypi {
+    pname = "WSME";
+    inherit version;
+    sha256 = "bd2dfc715bedcc8f4649611bc0c8a238f483dc01cff7102bc1efa6bea207b64b";
+  };
+
+  nativeBuildInputs = [ pbr ];
+
+  propagatedBuildInputs = [
+    netaddr
+    pytz
+    simplegeneric
+    six
+    webob
+  ];
+
+  nativeCheckInputs = [
+    nose
+    cherrypy
+    flask
+    flask-restful
+    glibcLocales
+    pecan
+    sphinx
+    transaction
+    webtest
+  ];
+
+  # from tox.ini, tests don't work with pytest
+  checkPhase = ''
+    nosetests wsme/tests tests/pecantest tests/test_sphinxext.py tests/test_flask.py --verbose
+  '';
+
+  meta = with lib; {
+    description = "Simplify the writing of REST APIs, and extend them with additional protocols";
+    homepage = "https://pythonhosted.org/WSME/";
+    changelog = "https://pythonhosted.org/WSME/changes.html";
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index e9241fe9d8f0..46e0ad73a351 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -274,6 +274,7 @@ mapAliases ({
   weakrefmethod = throw "weakrefmethod was removed since it's not needed in Python >= 3.4"; # added 2022-12-01
   webapp2 = throw "webapp2 is unmaintained since 2012"; # added 2022-05-29
   websocket_client = websocket-client; # added 2021-06-15
+  WSME = wsme; # added 2023-02-19
   xenomapper = throw "xenomapper was moved to pkgs.xenomapper"; # added 2021-12-31
   zc-buildout221 = zc-buildout; # added 2021-07-21
   zc_buildout_nix = throw "zc_buildout_nix was pinned to a version no longer compatible with other modules";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 204a4b33a5eb..c828ae03ad4d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12404,7 +12404,7 @@ self: super: with self; {
 
   wsgitools = callPackage ../development/python-modules/wsgitools { };
 
-  WSME = callPackage ../development/python-modules/WSME { };
+  wsme = callPackage ../development/python-modules/wsme { };
 
   wsnsimpy = callPackage ../development/python-modules/wsnsimpy { };
 
