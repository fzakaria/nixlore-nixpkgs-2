From: "Merijn Broeren" <merijnb@iloquent.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.flaskbabel: remove duplicate derivation
Date: Sat, 22 Oct 2022 10:13:52 +0000
Message-ID: <197197.patch.faadc56c25f6@nixpkgs.nixlore.dev>
In-Reply-To: <197197@nixpkgs.nixlore.dev>
References: <197197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197197/commits/faadc56c25f6433e10c6bc525193c4aedb544d81
X-GitHub-Login: merijnb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like these are not really maintained, just automatically updated. Bit silly to
have them both, so I picked the slightly more extensive one, fixed the license (both
were wrong, that might have drifted over time), added an alias and fixed proactively
all references to the dashless name.
---
 pkgs/applications/office/fava/default.nix     |  2 +-
 .../python-modules/flask-babel/default.nix    |  4 +--
 .../python-modules/flaskbabel/default.nix     | 29 -------------------
 .../poetry2nix/overrides/build-systems.json   |  3 --
 pkgs/servers/web-apps/searx/default.nix       |  2 +-
 pkgs/servers/web-apps/searxng/default.nix     |  2 +-
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 8 files changed, 6 insertions(+), 39 deletions(-)
 delete mode 100644 pkgs/development/python-modules/flaskbabel/default.nix

diff --git a/pkgs/applications/office/fava/default.nix b/pkgs/applications/office/fava/default.nix
index 10cd1e998504..8666919d374a 100644
--- a/pkgs/applications/office/fava/default.nix
+++ b/pkgs/applications/office/fava/default.nix
@@ -18,7 +18,7 @@ python3.pkgs.buildPythonApplication rec {
     cheroot
     click
     flask
-    flaskbabel
+    flask-babel
     jaraco_functools
     jinja2
     markdown2
diff --git a/pkgs/development/python-modules/flask-babel/default.nix b/pkgs/development/python-modules/flask-babel/default.nix
index 9a2aef0570ec..342378955627 100644
--- a/pkgs/development/python-modules/flask-babel/default.nix
+++ b/pkgs/development/python-modules/flask-babel/default.nix
@@ -35,8 +35,8 @@ buildPythonPackage rec {
       This is based on the Python babel module as well as pytz both of which are
       installed automatically for you if you install this library.
     '';
-    license = licenses.bsd2;
-    maintainers = teams.sage.members;
+    license = licenses.bsd3;
+    maintainers = teams.sage.members ++ (with maintainers; [ matejc ]);
     homepage = "https://github.com/python-babel/flask-babel";
   };
 }
diff --git a/pkgs/development/python-modules/flaskbabel/default.nix b/pkgs/development/python-modules/flaskbabel/default.nix
deleted file mode 100644
index a0e42e60c2e0..000000000000
--- a/pkgs/development/python-modules/flaskbabel/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, flask
-, jinja2
-, speaklater
-, babel
-, pytz
-}:
-
-buildPythonPackage rec {
-  pname = "Flask-Babel";
-  version = "2.0.0";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "f9faf45cdb2e1a32ea2ec14403587d4295108f35017a7821a2b1acb8cfd9257d";
-  };
-
-  propagatedBuildInputs = [ flask jinja2 speaklater babel pytz ];
-
-  meta = with lib; {
-    description = "Adds i18n/l10n support to Flask applications";
-    homepage = "https://github.com/mitsuhiko/flask-babel";
-    license = licenses.bsd0;
-    maintainers = with maintainers; [ matejc ];
-  };
-
-}
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/overrides/build-systems.json b/pkgs/development/tools/poetry2nix/poetry2nix/overrides/build-systems.json
index fd63cb1ff73e..05da986b66f9 100644
--- a/pkgs/development/tools/poetry2nix/poetry2nix/overrides/build-systems.json
+++ b/pkgs/development/tools/poetry2nix/poetry2nix/overrides/build-systems.json
@@ -5062,9 +5062,6 @@
   "flask-wtf": [
     "setuptools"
   ],
-  "flaskbabel": [
-    "setuptools"
-  ],
   "flatbuffers": [
     "setuptools"
   ],
diff --git a/pkgs/servers/web-apps/searx/default.nix b/pkgs/servers/web-apps/searx/default.nix
index 3d65fe463148..937f35151cb0 100644
--- a/pkgs/servers/web-apps/searx/default.nix
+++ b/pkgs/servers/web-apps/searx/default.nix
@@ -35,7 +35,7 @@ toPythonModule (buildPythonApplication rec {
     certifi
     python-dateutil
     flask
-    flaskbabel
+    flask-babel
     gevent
     grequests
     jinja2
diff --git a/pkgs/servers/web-apps/searxng/default.nix b/pkgs/servers/web-apps/searxng/default.nix
index 0ddfc5351e3f..2b1a6f69b512 100644
--- a/pkgs/servers/web-apps/searxng/default.nix
+++ b/pkgs/servers/web-apps/searxng/default.nix
@@ -27,7 +27,7 @@ python3.pkgs.buildPythonApplication rec {
     certifi
     python-dateutil
     flask
-    flaskbabel
+    flask-babel
     brotli
     jinja2
     langdetect
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index b5002b1ec743..057d2ccfdca9 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -75,6 +75,7 @@ mapAliases ({
   face_recognition_models = face-recognition-models; # added 2022-10-15
   fake_factory = throw "fake_factory has been removed because it is unused and deprecated by upstream since 2016."; # added 2022-05-30
   faulthandler = throw "faulthandler is built into ${python.executable}"; # added 2021-07-12
+  flaskbabel = flask-babel; # added 2022-10-22
   flask_login = flask-login; # added 2022-10-17
   flask_sqlalchemy = flask-sqlalchemy; # added 2022-07-20
   flask_testing = flask-testing; # added 2022-04-25
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 566303b24f69..fc6963f20ccc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3413,8 +3413,6 @@ in {
 
   flask-babel = callPackage ../development/python-modules/flask-babel { };
 
-  flaskbabel = callPackage ../development/python-modules/flaskbabel { };
-
   flask-babelex = callPackage ../development/python-modules/flask-babelex { };
 
   flask-basicauth = callPackage ../development/python-modules/flask-basicauth { };
