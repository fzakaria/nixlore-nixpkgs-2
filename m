From: "Matthias Thym" <git@thym.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] orange3: init at 3.34.0
Date: Tue, 03 Jan 2023 22:00:37 +0000
Message-ID: <208939.patch.5433101cbf85@nixpkgs.nixlore.dev>
In-Reply-To: <208939@nixpkgs.nixlore.dev>
References: <208939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208939/commits/5433101cbf85ae86c57c425a93fc15d63a305469
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/orange3/default.nix        | 82 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 84 insertions(+)
 create mode 100644 pkgs/development/python-modules/orange3/default.nix

diff --git a/pkgs/development/python-modules/orange3/default.nix b/pkgs/development/python-modules/orange3/default.nix
new file mode 100644
index 000000000000..d56d95e5d104
--- /dev/null
+++ b/pkgs/development/python-modules/orange3/default.nix
@@ -0,0 +1,82 @@
+{ lib
+, buildPythonPackage
+, pythonOlder
+, fetchFromGitHub
+, pyqt-builder
+, setuptools
+, setuptools-scm
+, baycomp
+, bottleneck
+, chardet
+, cython
+, httpx
+, keyring
+, keyrings-alt
+, openpyxl
+, opentsne
+, orange-canvas-core
+, orange-widget-base
+, pandas
+, pyqtgraph
+, python-louvain
+, pyyaml
+, qtconsole
+, serverfiles
+, xlrd
+, XlsxWriter
+}:
+
+buildPythonPackage rec {
+  pname = "orange3";
+  version = "3.34.0";
+  format = "setuptools";
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "biolab";
+    repo = pname;
+    rev = "refs/tags/${version}";
+    hash = "sha256-0kQRibXqDUMxVOpIlfgIkUSPWhmG5I0fG/EEde9Z+7g=";
+  };
+
+  buildInputs = [ pyqt-builder ];
+
+  nativeBuildInputs = [
+    setuptools
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = [
+    baycomp
+    bottleneck
+    chardet
+    cython
+    httpx
+    keyring
+    keyrings-alt
+    openpyxl
+    opentsne
+    orange-canvas-core
+    orange-widget-base
+    pandas
+    pyqtgraph
+    python-louvain
+    pyyaml
+    qtconsole
+    serverfiles
+    xlrd
+    XlsxWriter
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "Orange" ];
+
+  meta = with lib; {
+    description = "A data mining and visualization toolbox for novice and expert alike";
+    homepage = "https://orangedatamining.com/";
+    changelog = "https://github.com/biolab/orange3/releases/tag/${version}";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ totoroot ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fb175de7bb65..4e446d2ff22e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6602,6 +6602,8 @@ self: super: with self; {
 
   oralb-ble = callPackage ../development/python-modules/oralb-ble { };
 
+  orange3 = callPackage ../development/python-modules/orange3 { };
+
   orange-canvas-core = callPackage ../development/python-modules/orange-canvas-core { };
 
   orange-widget-base = callPackage ../development/python-modules/orange-widget-base { };
