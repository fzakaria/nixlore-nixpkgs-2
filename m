From: "Rakesh Gupta" <rakesh.gupta@formbay.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pycocotools: init at 2.0.0
Date: Thu, 11 Jun 2020 07:49:33 +0000
Message-ID: <90127.patch.7c71d09c1532@nixpkgs.nixlore.dev>
In-Reply-To: <90127@nixpkgs.nixlore.dev>
References: <90127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90127/commits/7c71d09c1532475d399ff7c3c68b5784bb680455
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pycocotools/default.nix    | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/pycocotools/default.nix

diff --git a/pkgs/development/python-modules/pycocotools/default.nix b/pkgs/development/python-modules/pycocotools/default.nix
new file mode 100644
index 000000000000..48c1fdd5619f
--- /dev/null
+++ b/pkgs/development/python-modules/pycocotools/default.nix
@@ -0,0 +1,40 @@
+{ buildPythonPackage
+, cython
+, fetchPypi
+, lib
+, matplotlib
+, numpy
+, pytest
+}:
+buildPythonPackage rec {
+  pname = "pycocotools";
+  version = "2.0.0";
+
+  src = fetchPypi {
+    inherit pname version ;
+    sha256 = "cbb8c2fbab80450a67ee9879c63b0bc8a69e58dd9a0153d55de404c0d383a94b";
+  };
+
+  nativeBuildInputs = [
+    cython
+  ];
+
+  checkInputs = [
+    numpy
+    pytest
+    matplotlib
+  ];
+
+  # No tests available on pypi.org
+  doCheck = false;
+
+  pythonImportsCheck = [ "pycocotools" ];
+
+  meta = with lib; {
+    description = "COCO API - http://cocodataset.org/";
+    homepage = "https://github.com/cocodataset/cocoapi";
+    license = licenses.bsd0;
+    maintainers = with maintainers; [ rakesh4g ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c09db1550038..751d92f09fd2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4955,6 +4955,8 @@ in {
 
   pycmarkgfm = callPackage ../development/python-modules/pycmarkgfm { };
 
+  pycocotools = callPackage ../development/python-modules/pycocotools { };
+
   pycodestyle = callPackage ../development/python-modules/pycodestyle { };
 
   pycognito = callPackage ../development/python-modules/pycognito { };
