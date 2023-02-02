From: "John D. Boy" <2187261+jboynyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.leidenalg: init at 0.9.1
Date: Thu, 02 Feb 2023 11:59:59 +0000
Message-ID: <214166.patch.a6029ddfbb79@nixpkgs.nixlore.dev>
In-Reply-To: <214166@nixpkgs.nixlore.dev>
References: <214166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214166/commits/a6029ddfbb798329ab4587519369a6bef083e38d
X-GitHub-Login: jboynyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/leidenalg/default.nix      | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/leidenalg/default.nix

diff --git a/pkgs/development/python-modules/leidenalg/default.nix b/pkgs/development/python-modules/leidenalg/default.nix
new file mode 100644
index 000000000000..7d8207e53143
--- /dev/null
+++ b/pkgs/development/python-modules/leidenalg/default.nix
@@ -0,0 +1,56 @@
+{ lib
+, buildPythonPackage
+, ddt
+, fetchPypi
+, igraph
+, igraph-c
+, pythonOlder
+, setuptools-scm
+, unittestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "leidenalg";
+  version = "0.9.1";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-flz+O2+A8yuQ9V81xo1KmQsEibEoLPP6usjNpJiJdfM=";
+  };
+
+  postPatch = ''
+    substituteInPlace ./setup.py \
+      --replace "[\"/usr/include/igraph\", \"/usr/local/include/igraph\"]" \
+                "[\"${igraph-c.dev}/include/igraph\"]"
+
+    rm -r vendor
+  '';
+
+  nativeBuildInputs = [
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = [
+    igraph
+    igraph-c
+  ];
+
+  doCheck = true;
+
+  checkInputs = [
+    ddt
+    unittestCheckHook
+  ];
+
+  pythonImportsCheck = [ "leidenalg" ];
+
+  meta = with lib; {
+    description = "Implementation of the Leiden algorithm for various quality functions to be used with igraph in Python";
+    homepage = "https://leidenalg.readthedocs.io";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ jboy ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 22be0e013bbc..f5be11954e55 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5249,6 +5249,10 @@ self: super: with self; {
     inherit (pkgs.darwin.apple_sdk.frameworks) AppKit;
   };
 
+  leidenalg = callPackage ../development/python-modules/leidenalg {
+    igraph-c = pkgs.igraph;
+  };
+
   lektor = callPackage ../development/python-modules/lektor { };
 
   leveldb = callPackage ../development/python-modules/leveldb { };
