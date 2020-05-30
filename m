From: "Moritz Schaefer" <mail@moritzs.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] scikit-plot: 0.3.7
Date: Sat, 30 May 2020 12:22:31 +0000
Message-ID: <89213.patch.259d879a5e9d@nixpkgs.nixlore.dev>
In-Reply-To: <89213@nixpkgs.nixlore.dev>
References: <89213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89213/commits/259d879a5e9d538ac013009319d204c87a75e4f7
X-GitHub-Login: moritzschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/scikit-plot/default.nix    | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/scikit-plot/default.nix

diff --git a/pkgs/development/python-modules/scikit-plot/default.nix b/pkgs/development/python-modules/scikit-plot/default.nix
new file mode 100644
index 000000000000..bf7d260d28cc
--- /dev/null
+++ b/pkgs/development/python-modules/scikit-plot/default.nix
@@ -0,0 +1,36 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, matplotlib
+, scipy
+, scikitlearn
+, joblib
+, pytest
+, python
+}:
+
+buildPythonPackage rec {
+  version = "0.3.7";
+  pname = "scikit-plot";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "2c7948817fd2dc06879cfe3c1fdde56a8e71fa5ac626ffbe79f043650baa6242";
+  };
+
+  buildInputs = [  ];
+  checkInputs = [ pytest ];
+  propagatedBuildInputs = [ matplotlib scikitlearn scipy joblib ];
+
+  doCheck = false;
+
+  checkPhase = ''
+    pytest scikitplot/tests
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/reiinakano/scikit-plot";
+    description = "An intuitive library to add plotting functionality to scikit-learn objects. ";
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 130228edfb42..cd0bececa5e5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7422,6 +7422,8 @@ in {
   pyensembl = callPackage ../development/python-modules/pyensembl { };
 
   gffutils = callPackage ../development/python-modules/gffutils { };
+
+  scikit-plot = callPackage ../development/python-modules/scikit-plot { };
 });
 
 in fix' (extends overrides packages)
