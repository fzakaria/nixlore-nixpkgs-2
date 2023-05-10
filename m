From: "nviets" <nathan.g.viets@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.contextvars: init at 2.4
Date: Wed, 10 May 2023 23:38:58 +0000
Message-ID: <231189.patch.2165b6acc0c1@nixpkgs.nixlore.dev>
In-Reply-To: <231189@nixpkgs.nixlore.dev>
References: <231189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231189/commits/2165b6acc0c1b920422e4f45581ce4088af237c0
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/contextvars/default.nix    |  55 +++++++++
 .../python-modules/shiny/default.nix          | 104 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   4 +
 3 files changed, 163 insertions(+)
 create mode 100644 pkgs/development/python-modules/contextvars/default.nix
 create mode 100644 pkgs/development/python-modules/shiny/default.nix

diff --git a/pkgs/development/python-modules/contextvars/default.nix b/pkgs/development/python-modules/contextvars/default.nix
new file mode 100644
index 000000000000..a4336299ad5b
--- /dev/null
+++ b/pkgs/development/python-modules/contextvars/default.nix
@@ -0,0 +1,55 @@
+{ lib
+, stdenv
+, buildPythonPackage
+, fetchFromGitHub
+, python
+, pythonOlder
+, setuptools
+, immutables
+# Test inputs
+, pytest
+}:
+
+buildPythonPackage rec {
+  pname = "contextvars";
+  version = "2.4";
+  format = "setuptools";
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "MagicStack";
+    repo = "contextvars";
+    rev = "v${version}";
+    hash = "sha256-66VgtTYf4e3+nnH3Xala5+ujIFoSxRWch7azXyLWinM=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    immutables
+  ];
+
+  nativeCheckInputs = [
+    pytest
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+    pytest tests/
+    runHook postCheck
+  '';
+
+  doCheck = true;
+
+  pythonImportsCheck = [ "contextvars" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/MagicStack/contextvars";
+    description = "This package implements a backport of Python 3.7 contextvars module";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ nviets ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/python-modules/shiny/default.nix b/pkgs/development/python-modules/shiny/default.nix
new file mode 100644
index 000000000000..3336396c9881
--- /dev/null
+++ b/pkgs/development/python-modules/shiny/default.nix
@@ -0,0 +1,104 @@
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
+, contextvars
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
+, timezonefinder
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
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 18e8d2459273..24bf24a2dbd6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2101,6 +2101,8 @@ self: super: with self; {
 
   contexttimer = callPackage ../development/python-modules/contexttimer { };
 
+  contextvars = callPackage ../development/python-modules/contextvars { };
+
   contourpy = callPackage ../development/python-modules/contourpy { };
 
   convertdate = callPackage ../development/python-modules/convertdate { };
@@ -11186,6 +11188,8 @@ self: super: with self; {
     inherit (pkgs) cmake llvmPackages qt6;
   });
 
+  shiny = callPackage ../development/python-modules/shiny { };
+
   shippai = callPackage ../development/python-modules/shippai { };
 
   shiv = callPackage ../development/python-modules/shiv { };
