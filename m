From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/18] python3Packages.fann2: init at 1.1.2
Date: Thu, 24 Feb 2022 00:29:24 +0000
Message-ID: <161596.patch.0f2f38c8b723@nixpkgs.nixlore.dev>
In-Reply-To: <161596@nixpkgs.nixlore.dev>
References: <161596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161596/commits/0f2f38c8b7236912919c93dd8f58247f369ffeae
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fann2/default.nix          | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/fann2/default.nix

diff --git a/pkgs/development/python-modules/fann2/default.nix b/pkgs/development/python-modules/fann2/default.nix
new file mode 100644
index 000000000000..6476fd3fed70
--- /dev/null
+++ b/pkgs/development/python-modules/fann2/default.nix
@@ -0,0 +1,48 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, swig
+, libfann
+}:
+
+let
+  pname = "fann2";
+  version = "1.1.2";
+in
+buildPythonPackage {
+  inherit pname version;
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-zcoKZa1I4IMgZyr/44w91OoV4ngh5eHbn6KzQpm91B4=";
+  };
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace "  find_fann()" "  # find_fann()" \
+      --replace "= find_swig()" "= '${swig}/bin/swig'"
+  '';
+
+  nativeBuildInputs = [
+    swig
+  ];
+
+  buildInputs = [
+    libfann.dev
+  ];
+
+  # no tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "fann2"
+  ];
+
+  meta = with lib; {
+    description = "Fast Artificial Neural Network Library (FANN) Python bindings";
+    homepage = "https://github.com/FutureLinkCorporation/fann2";
+    license = licenses.lgpl2Plus;
+    maintainers = teams.mycroft.members;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 450dc1889376..1f34552c450b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2803,6 +2803,10 @@ in {
 
   falcon = callPackage ../development/python-modules/falcon { };
 
+  fann2 = callPackage ../development/python-modules/fann2 {
+    inherit (pkgs) libfann;
+  };
+
   faraday-agent-parameters-types = callPackage ../development/python-modules/faraday-agent-parameters-types { };
 
   faraday-plugins = callPackage ../development/python-modules/faraday-plugins { };
