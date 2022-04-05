From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.lektor: disable on older Python releases
Date: Tue, 05 Apr 2022 20:13:22 +0000
Message-ID: <167398.patch.bf2d815f5f96@nixpkgs.nixlore.dev>
In-Reply-To: <167398@nixpkgs.nixlore.dev>
References: <167398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167398/commits/bf2d815f5f96075ee468f83b35a316ae8bb895d9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Enable tests
- Add pythonImportsCheck
- Adjust inputs
---
 .../python-modules/lektor/default.nix         | 74 +++++++++++++------
 1 file changed, 50 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/python-modules/lektor/default.nix b/pkgs/development/python-modules/lektor/default.nix
index a0584dd06cbe..020506d51910 100644
--- a/pkgs/development/python-modules/lektor/default.nix
+++ b/pkgs/development/python-modules/lektor/default.nix
@@ -1,27 +1,28 @@
 { lib
+, Babel
 , buildPythonPackage
-, fetchFromGitHub
 , click
-, filetype
-, watchdog
 , exifread
-, requests
-, mistune
+, fetchFromGitHub
+, filetype
+, flask
 , inifile
-, Babel
 , jinja2
-, flask
+, marshmallow
+, marshmallow-dataclass
+, mistune
+, pip
 , pyopenssl
-, ndg-httpsclient
-, pytestCheckHook
-, pytest-cov
+, pytest-click
 , pytest-mock
 , pytest-pylint
-, pytest-click
+, pytestCheckHook
+, pythonOlder
 , python-slugify
-, isPy27
-, functools32
+, requests
 , setuptools
+, watchdog
+, werkzeug
 }:
 
 buildPythonPackage rec {
@@ -29,30 +30,55 @@ buildPythonPackage rec {
   version = "3.3.3";
   format = "pyproject";
 
+  disabled = pythonOlder "3.7";
+
   src = fetchFromGitHub {
     owner = "lektor";
-    repo = "lektor";
+    repo = pname;
     rev = "refs/tags/v${version}";
-    sha256 = "sha256-3jPN4VQdIUVjSSGJxPek2RrnXzCwkDxoEBqk4vuL+nc=";
+    hash = "sha256-3jPN4VQdIUVjSSGJxPek2RrnXzCwkDxoEBqk4vuL+nc=";
   };
 
   propagatedBuildInputs = [
-    click filetype watchdog exifread requests mistune inifile Babel jinja2
-    flask pyopenssl python-slugify ndg-httpsclient setuptools
-  ] ++ lib.optionals isPy27 [ functools32 ];
+    Babel
+    click
+    exifread
+    filetype
+    flask
+    inifile
+    jinja2
+    marshmallow
+    marshmallow-dataclass
+    mistune
+    pip
+    pyopenssl
+    python-slugify
+    requests
+    setuptools
+    watchdog
+    werkzeug
+  ];
 
   checkInputs = [
-    pytestCheckHook pytest-cov pytest-mock pytest-pylint pytest-click
+    pytest-click
+    pytest-mock
+    pytest-pylint
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "lektor"
   ];
 
-  # many errors -- tests assume inside of git repo, linting errors 13/317 fail
-  doCheck = false;
+  disabledTests = [
+    # Test requires network access
+    "test_path_installed_plugin_is_none"
+  ];
 
   meta = with lib; {
     description = "A static content management system";
-    homepage    = "https://www.getlektor.com/";
-    license     = licenses.bsd0;
+    homepage = "https://www.getlektor.com/";
+    license = licenses.bsd0;
     maintainers = with maintainers; [ costrouc ];
   };
-
 }
