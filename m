From: "Nathan Viets" <nathan.g.viets@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] added shiny for python
Date: Wed, 10 May 2023 02:34:57 +0000
Message-ID: <230987.patch.49728e60cc86@nixpkgs.nixlore.dev>
In-Reply-To: <230987@nixpkgs.nixlore.dev>
References: <230987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230987/commits/49728e60cc864be47778d2f5a03236c04907556d
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/shiny/default.nix          | 106 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 108 insertions(+)
 create mode 100644 pkgs/development/python-modules/shiny/default.nix

diff --git a/pkgs/development/python-modules/shiny/default.nix b/pkgs/development/python-modules/shiny/default.nix
new file mode 100644
index 000000000000..57e83e2131f3
--- /dev/null
+++ b/pkgs/development/python-modules/shiny/default.nix
@@ -0,0 +1,106 @@
+{ lib
+, stdenv
+, buildPythonPackage
+, fetchFromGitHub
+, python
+, pythonOlder
+, setuptools
+# Install requires
+, typing-extensions
+, uvicorn
+, starlette
+, contextvars # weird backport?
+, websockets
+, python-multipart
+, htmltools
+, click
+, markdown-it-py
+, mdit-py-plugins
+, linkify-it-py
+, appdirs
+, asgiref
+, importlib-metadata
+# Test inputs
+, pytest
+, pytest-asyncio
+, pytest-playwright
+, pytest-xdist
+, pytest-timeout
+, psutil
+, astropy
+#, suntime # old package
+, timezonefinder
+#, ipyleaflet # can add this
+#, shinywidgets # can add this
+, seaborn
+, plotnine
+, plotly
+}:
+
+buildPythonPackage rec {
+  pname = "shiny";
+  version = "0.3.3";
+  format = "setuptools";
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "rstudio";
+    repo = "py-shiny";
+    rev = "v${version}";
+    hash = "sha256-xaLVaiVKzCTGzTdRDRCkmCr+ZebYl4OdRihsTh+cd88=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    typing-extensions
+    uvicorn
+    starlette
+    contextvars
+    websockets
+    python-multipart
+    htmltools
+    click
+    markdown-it-py
+    mdit-py-plugins
+    linkify-it-py
+    appdirs
+    asgiref
+    importlib-metadata
+  ];
+
+  nativeCheckInputs = [
+    pytest
+    pytest-asyncio
+    pytest-playwright
+    pytest-xdist
+    pytest-timeout
+    psutil
+    astropy
+    timezonefinder
+    seaborn
+    plotnine
+    plotly
+  ];
+
+  # skip test that has issue with contextvars
+  checkPhase = ''
+    runHook preCheck
+    pytest tests/ -k "not test_coro_hybrid_context"
+    runHook postCheck
+  '';
+
+  doCheck = true;
+
+  pythonImportsCheck = [ "shiny" ];
+
+  meta = with lib; {
+    homepage = "https://shiny.rstudio.com/py/";
+    description = "Shiny for Python";
+    license = licenses.mit;
+    maintainers = with maintainers; [ nviets ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7b3b2bca633c..224a1506d2df 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2049,6 +2049,8 @@ self: super: with self; {
 
   contexttimer = callPackage ../development/python-modules/contexttimer { };
 
+  contextvars = callPackage ../development/python-modules/contextvars { };
+
   contourpy = callPackage ../development/python-modules/contourpy { };
 
   convertdate = callPackage ../development/python-modules/convertdate { };
