From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] WIP: python310Packages.panel: 0.14.4 -> 1.1.0
Date: Thu, 09 Feb 2023 00:01:31 +0000
Message-ID: <215406.patch.88620da65518@nixpkgs.nixlore.dev>
In-Reply-To: <215406@nixpkgs.nixlore.dev>
References: <215406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215406/commits/88620da655187c6a83b9d149e9b71625d44e9eb1
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/holoviz/panel/releases/tag/v1.0.0
https://github.com/holoviz/panel/releases/tag/v1.0.1
https://github.com/holoviz/panel/releases/tag/v1.0.2
https://github.com/holoviz/panel/releases/tag/v1.0.3
https://github.com/holoviz/panel/releases/tag/v1.0.4
https://github.com/holoviz/panel/releases/tag/v1.1.0
https://github.com/holoviz/panel/releases/tag/v1.1.1
---
 .../python-modules/panel/default.nix          | 133 +++++++++++++++---
 1 file changed, 117 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/panel/default.nix b/pkgs/development/python-modules/panel/default.nix
index 0af1060b5d00..4ebd1f39fbea 100644
--- a/pkgs/development/python-modules/panel/default.nix
+++ b/pkgs/development/python-modules/panel/default.nix
@@ -1,35 +1,86 @@
 { lib
 , buildPythonPackage
-, fetchPypi
-, pythonRelaxDepsHook
+, fetchFromGitHub
+
+# build-system
+, setuptools
+
+# dependencies
 , bleach
 , bokeh
+, linkify-it-py
+, markdown
+, markdown-it-py
+, mdit-py-plugins
+, pandas
 , param
 , pyviz-comms
-, markdown
-, pyct
 , requests
-, setuptools
 , tqdm
 , typing-extensions
+, xyzservices
+
+# optionals: recommended
+, jupyterlab
+, holoviews
+, matplotlib
+, pillow
+, plotly
+
+# optionals: ui
+, playwright
+, pytest-playwright
+
+# tests
+, aiohttp
+, altair
+, channels
+, croniter
+, datashader
+, django
+, fastparquet
+, folium
+, graphviz
+, hvplot
+, ipympl
+, ipyvuetify
+, ipywidgets
+, lxml
+, networkx
+, pydeck
+, pygraphviz
+, pyinstrument
+, pyvista
+, scikit-image
+, scikit-learn
+, seaborn
+, streamz
+, vega_datasets
+, vtk
+, xarray
+, xgboost
 }:
 
 buildPythonPackage rec {
   pname = "panel";
-  version = "0.14.4";
-
-  format = "wheel";
+  version = "1.1.1";
+  format = "pyproject";
 
-  # We fetch a wheel because while we can fetch the node
-  # artifacts using npm, the bundling invoked in setup.py
-  # tries to fetch even more artifacts
-  src = fetchPypi {
-    inherit pname version format;
-    hash = "sha256-3U/PL8cnbNPw3xEM56YZesQEDXTE79yMCSsjdxwfUU0=";
+  src = fetchFromGitHub {
+    owner = "holoviz";
+    repo = "panel";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-5WDaahzb3wvmxdXRFx87V6kIEipckvBuqD+yINRiJKA=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py --replace \
+      'version=get_setup_version("panel"),' \
+      'version="${version}",'
+  '';
+
   nativeBuildInputs = [
-    pythonRelaxDepsHook
+    setuptools
   ];
 
   pythonRelaxDeps = [
@@ -39,16 +90,34 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     bleach
     bokeh
+    linkify-it-py
     markdown
+    markdown-it-py
+    mdit-py-plugins
+    pandas
     param
-    pyct
     pyviz-comms
     requests
     setuptools
     tqdm
     typing-extensions
+    xyzservices
   ];
 
+  passthru.optional-dependencies = {
+    recommended = [
+      jupyterlab
+      holoviews
+      matplotlib
+      pillow
+      plotly
+    ];
+    ui = [
+      playwright
+      pytest-playwright
+    ];
+  };
+
   pythonImportsCheck = [
     "panel"
   ];
@@ -56,6 +125,38 @@ buildPythonPackage rec {
   # infinite recursion in test dependencies (hvplot)
   doCheck = false;
 
+  nativeCheckInputs = [
+    aiohttp
+    altair
+    channels
+    croniter
+    datashader
+    django
+    fastparquet
+    folium
+    graphviz
+    holoviews
+    hvplot
+    ipympl
+    ipyvuetify
+    ipywidgets
+    lxml
+    networkx
+    plotly
+    pydeck
+    pygraphviz
+    pyinstrument
+    pyvista
+    scikit-image
+    scikit-learn
+    seaborn
+    streamz
+    vega_datasets
+    vtk
+    xarray
+    xgboost
+  ];
+
   meta = with lib; {
     description = "A high level dashboarding library for python visualization libraries";
     homepage = "https://github.com/holoviz/panel";
