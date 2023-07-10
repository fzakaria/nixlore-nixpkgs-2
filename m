From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] streamlit: manage as python-modules
Date: Mon, 10 Jul 2023 05:14:51 +0000
Message-ID: <242594.patch.edc5d13ef3d3@nixpkgs.nixlore.dev>
In-Reply-To: <242594@nixpkgs.nixlore.dev>
References: <242594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242594/commits/edc5d13ef3d37c60b3a35b68463b5cd25f9f50e7
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../machine-learning/streamlit/default.nix    | 81 -------------------
 .../python-modules/streamlit/default.nix      | 81 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +-
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 85 insertions(+), 83 deletions(-)
 delete mode 100755 pkgs/applications/science/machine-learning/streamlit/default.nix
 create mode 100755 pkgs/development/python-modules/streamlit/default.nix

diff --git a/pkgs/applications/science/machine-learning/streamlit/default.nix b/pkgs/applications/science/machine-learning/streamlit/default.nix
deleted file mode 100755
index 36b03152f787..000000000000
--- a/pkgs/applications/science/machine-learning/streamlit/default.nix
+++ /dev/null
@@ -1,81 +0,0 @@
-{ lib
-, altair
-, blinker
-, buildPythonApplication
-, cachetools
-, click
-, fetchPypi
-, gitpython
-, importlib-metadata
-, jinja2
-, pillow
-, protobuf3
-, pyarrow
-, pydeck
-, pympler
-, requests
-, rich
-, semver
-, setuptools
-, tenacity
-, toml
-, tornado
-, tzlocal
-, validators
-, watchdog
-}:
-
-buildPythonApplication rec {
-  pname = "streamlit";
-  version = "1.24.0";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version format;
-    hash = "sha256-NSX6zpTHh5JzPFbWOja0iEUVDjume7UKGa20xZdagiU=";
-  };
-
-  propagatedBuildInputs = [
-    altair
-    blinker
-    cachetools
-    click
-    gitpython
-    importlib-metadata
-    jinja2
-    pillow
-    protobuf3
-    pyarrow
-    pydeck
-    pympler
-    requests
-    rich
-    semver
-    setuptools
-    tenacity
-    toml
-    tornado
-    tzlocal
-    validators
-    watchdog
-  ];
-
-  # pypi package does not include the tests, but cannot be built with fetchFromGitHub
-  doCheck = false;
-
-  pythonImportsCheck = [
-    "streamlit"
-  ];
-
-  postInstall = ''
-    rm $out/bin/streamlit.cmd # remove windows helper
-  '';
-
-  meta = with lib; {
-    homepage = "https://streamlit.io/";
-    changelog = "https://github.com/streamlit/streamlit/releases/tag/${version}";
-    description = "The fastest way to build custom ML tools";
-    maintainers = with maintainers; [ yrashk ];
-    license = licenses.asl20;
-  };
-}
diff --git a/pkgs/development/python-modules/streamlit/default.nix b/pkgs/development/python-modules/streamlit/default.nix
new file mode 100755
index 000000000000..29a3499bbf86
--- /dev/null
+++ b/pkgs/development/python-modules/streamlit/default.nix
@@ -0,0 +1,81 @@
+{ lib
+, altair
+, blinker
+, buildPythonPackage
+, cachetools
+, click
+, fetchPypi
+, gitpython
+, importlib-metadata
+, jinja2
+, pillow
+, protobuf3
+, pyarrow
+, pydeck
+, pympler
+, requests
+, rich
+, semver
+, setuptools
+, tenacity
+, toml
+, tornado
+, tzlocal
+, validators
+, watchdog
+}:
+
+buildPythonPackage rec {
+  pname = "streamlit";
+  version = "1.24.0";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version format;
+    hash = "sha256-NSX6zpTHh5JzPFbWOja0iEUVDjume7UKGa20xZdagiU=";
+  };
+
+  propagatedBuildInputs = [
+    altair
+    blinker
+    cachetools
+    click
+    gitpython
+    importlib-metadata
+    jinja2
+    pillow
+    protobuf3
+    pyarrow
+    pydeck
+    pympler
+    requests
+    rich
+    semver
+    setuptools
+    tenacity
+    toml
+    tornado
+    tzlocal
+    validators
+    watchdog
+  ];
+
+  # pypi package does not include the tests, but cannot be built with fetchFromGitHub
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "streamlit"
+  ];
+
+  postInstall = ''
+    rm $out/bin/streamlit.cmd # remove windows helper
+  '';
+
+  meta = with lib; {
+    homepage = "https://streamlit.io/";
+    changelog = "https://github.com/streamlit/streamlit/releases/tag/${version}";
+    description = "The fastest way to build custom ML tools";
+    maintainers = with maintainers; [ yrashk ];
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9e332ce77927..6901050bd27a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38022,8 +38022,6 @@ with pkgs;
 
   stone-kingdoms = callPackage ../games/stone-kingdoms { };
 
-  streamlit = python3Packages.callPackage ../applications/science/machine-learning/streamlit { };
-
   stt = callPackage ../tools/audio/stt { };
 
   stuntrally = callPackage ../games/stuntrally
@@ -38758,6 +38756,8 @@ with pkgs;
 
   sc2-headless = callPackage ../applications/science/machine-learning/sc2-headless { };
 
+  streamlit = with python3Packages; toPythonApplication streamlit;
+
   uarmsolver = callPackage ../applications/science/machine-learning/uarmsolver { };
 
   ### SCIENCE/MATH
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0c8b32b1e8b7..1396311cc2e3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12170,6 +12170,8 @@ self: super: with self; {
 
   streamlabswater = callPackage ../development/python-modules/streamlabswater { };
 
+  streamlit = callPackage ../development/python-modules/streamlit { };
+
   streamz = callPackage ../development/python-modules/streamz { };
 
   strenum =  callPackage ../development/python-modules/strenum { };
