From: "Philippe Nguyen" <nphilou@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pydeck: init at 0.7.1
Date: Sat, 06 Nov 2021 10:35:41 +0000
Message-ID: <144854.patch.fb569d2b5638@nixpkgs.nixlore.dev>
In-Reply-To: <144854@nixpkgs.nixlore.dev>
References: <144854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144854/commits/fb569d2b56386f127bd9f80d1704332f888e50a9
X-GitHub-Login: nphilou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pydeck/default.nix         | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/pydeck/default.nix

diff --git a/pkgs/development/python-modules/pydeck/default.nix b/pkgs/development/python-modules/pydeck/default.nix
new file mode 100644
index 000000000000..b8ed5d9b4b64
--- /dev/null
+++ b/pkgs/development/python-modules/pydeck/default.nix
@@ -0,0 +1,53 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, ipykernel
+, ipywidgets
+, jinja2
+, numpy
+, pandas
+, pytestCheckHook
+, pytest
+, pythonOlder
+, traitlets
+}:
+
+buildPythonPackage rec {
+  pname = "pydeck";
+  version = "0.7.1";
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0bmx5q1mpdp2rx89qp1bd8b6s8a5l6zn5jyp4xny243mkz4h2xlh";
+  };
+
+  propagatedBuildInputs =  [
+    ipykernel
+    ipywidgets
+    jinja2
+    numpy
+    traitlets
+  ];
+
+  checkInputs =  [
+    pytestCheckHook
+    pandas
+  ];
+
+  disabledTests = [
+    # touches network
+    "test_nbconvert"
+  ];
+
+  pythonImportsCheck = [
+    "pydeck"
+  ];
+
+  meta = with lib; {
+    description = "Python bindings for spatial visualizations with deck.gl";
+    homepage = "https://github.com/visgl/deck.gl/tree/master/bindings/pydeck";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ nphilou ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ff164908e448..0c4817d77d4e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6284,6 +6284,8 @@ in {
 
   pydbus = callPackage ../development/python-modules/pydbus { };
 
+  pydeck = callPackage ../development/python-modules/pydeck { };
+
   pydeconz = callPackage ../development/python-modules/pydeconz { };
 
   pydelijn = callPackage ../development/python-modules/pydelijn { };
