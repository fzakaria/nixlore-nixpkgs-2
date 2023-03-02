From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] python310Packages.nikola: Normalize attribute, pname, dirname
Date: Thu, 02 Mar 2023 13:34:34 +0000
Message-ID: <219173.patch.02c762461830@nixpkgs.nixlore.dev>
In-Reply-To: <219173@nixpkgs.nixlore.dev>
References: <219173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219173/commits/02c7624618302b6a1f01454df14c1a866e8854be
X-GitHub-Login: loicreynier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/Nikola/default.nix         | 112 ------------------
 .../python-modules/nikola/default.nix         | 112 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +-
 3 files changed, 113 insertions(+), 113 deletions(-)
 delete mode 100644 pkgs/development/python-modules/Nikola/default.nix
 create mode 100644 pkgs/development/python-modules/nikola/default.nix

diff --git a/pkgs/development/python-modules/Nikola/default.nix b/pkgs/development/python-modules/Nikola/default.nix
deleted file mode 100644
index 5b213a7bd6cb..000000000000
--- a/pkgs/development/python-modules/Nikola/default.nix
+++ /dev/null
@@ -1,112 +0,0 @@
-{ lib
-, aiohttp
-, babel
-, blinker
-, buildPythonPackage
-, python-dateutil
-, docutils
-, doit
-, fetchPypi
-, freezegun
-, ghp-import
-, hsluv
-, html5lib
-, ipykernel
-, jinja2
-, lxml
-, mako
-, markdown
-, micawber
-, mock
-, natsort
-, notebook
-, phpserialize
-, piexif
-, pillow
-, pygal
-, pygments
-, pyphen
-, PyRSS2Gen
-, pytestCheckHook
-, pythonOlder
-, requests
-, ruamel-yaml
-, stdenv
-, toml
-, typogrify
-, unidecode
-, watchdog
-, Yapsy
-}:
-
-buildPythonPackage rec {
-  pname = "Nikola";
-  version = "8.2.3";
-  disabled = pythonOlder "3.7";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-c8eadkmYWS88nGwi6QwPqHg7FBXlkdazKSrbWDMw/UA=";
-  };
-
-  propagatedBuildInputs = [
-    aiohttp
-    babel
-    blinker
-    python-dateutil
-    docutils
-    doit
-    ghp-import
-    hsluv
-    html5lib
-    ipykernel
-    jinja2
-    lxml
-    mako
-    markdown
-    micawber
-    natsort
-    notebook
-    phpserialize
-    piexif
-    pillow
-    pygal
-    pygments
-    pyphen
-    PyRSS2Gen
-    requests
-    ruamel-yaml
-    toml
-    typogrify
-    unidecode
-    watchdog
-    Yapsy
-  ];
-
-  nativeCheckInputs = [
-    freezegun
-    mock
-    pytestCheckHook
-  ];
-
-  postPatch = ''
-    substituteInPlace setup.cfg \
-      --replace "--cov nikola --cov-report term-missing" ""
-  '';
-
-  disabledTests = [
-    # AssertionError
-    "test_compiling_markdown"
-  ];
-
-  pythonImportsCheck = [ "nikola" ];
-
-  meta = with lib; {
-    description = "Static website and blog generator";
-    homepage = "https://getnikola.com/";
-    license = licenses.mit;
-    maintainers = with maintainers; [ jluttine ];
-    # All tests fail
-    broken = stdenv.isDarwin;
-  };
-}
diff --git a/pkgs/development/python-modules/nikola/default.nix b/pkgs/development/python-modules/nikola/default.nix
new file mode 100644
index 000000000000..a254348cd02f
--- /dev/null
+++ b/pkgs/development/python-modules/nikola/default.nix
@@ -0,0 +1,112 @@
+{ lib
+, aiohttp
+, babel
+, blinker
+, buildPythonPackage
+, python-dateutil
+, docutils
+, doit
+, fetchPypi
+, freezegun
+, ghp-import
+, hsluv
+, html5lib
+, ipykernel
+, jinja2
+, lxml
+, mako
+, markdown
+, micawber
+, mock
+, natsort
+, notebook
+, phpserialize
+, piexif
+, pillow
+, pygal
+, pygments
+, pyphen
+, PyRSS2Gen
+, pytestCheckHook
+, pythonOlder
+, requests
+, ruamel-yaml
+, stdenv
+, toml
+, typogrify
+, unidecode
+, watchdog
+, Yapsy
+}:
+
+buildPythonPackage rec {
+  pname = "nikola";
+  version = "8.2.3";
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-c8eadkmYWS88nGwi6QwPqHg7FBXlkdazKSrbWDMw/UA=";
+  };
+
+  propagatedBuildInputs = [
+    aiohttp
+    babel
+    blinker
+    python-dateutil
+    docutils
+    doit
+    ghp-import
+    hsluv
+    html5lib
+    ipykernel
+    jinja2
+    lxml
+    mako
+    markdown
+    micawber
+    natsort
+    notebook
+    phpserialize
+    piexif
+    pillow
+    pygal
+    pygments
+    pyphen
+    PyRSS2Gen
+    requests
+    ruamel-yaml
+    toml
+    typogrify
+    unidecode
+    watchdog
+    Yapsy
+  ];
+
+  nativeCheckInputs = [
+    freezegun
+    mock
+    pytestCheckHook
+  ];
+
+  postPatch = ''
+    substituteInPlace setup.cfg \
+      --replace "--cov nikola --cov-report term-missing" ""
+  '';
+
+  disabledTests = [
+    # AssertionError
+    "test_compiling_markdown"
+  ];
+
+  pythonImportsCheck = [ "nikola" ];
+
+  meta = with lib; {
+    description = "Static website and blog generator";
+    homepage = "https://getnikola.com/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ jluttine ];
+    # All tests fail
+    broken = stdenv.isDarwin;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8492b82ca4cd..616a1a3aee9a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6378,7 +6378,7 @@ self: super: with self; {
 
   nidaqmx = callPackage ../development/python-modules/nidaqmx { };
 
-  Nikola = callPackage ../development/python-modules/Nikola { };
+  nikola = callPackage ../development/python-modules/nikola { };
 
   niko-home-control = callPackage ../development/python-modules/niko-home-control { };
 
