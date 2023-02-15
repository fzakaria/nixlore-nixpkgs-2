From: "Enno Richter" <enno@nerdworks.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.pyfume: init at 0.2.25
Date: Wed, 15 Feb 2023 06:19:53 +0000
Message-ID: <216442.patch.11f9b1db5637@nixpkgs.nixlore.dev>
In-Reply-To: <216442@nixpkgs.nixlore.dev>
References: <216442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216442/commits/11f9b1db5637129e3ef2a80ccccff2111ffef5df
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyfume/default.nix         | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyfume/default.nix

diff --git a/pkgs/development/python-modules/pyfume/default.nix b/pkgs/development/python-modules/pyfume/default.nix
new file mode 100644
index 000000000000..5c1502e4b0cf
--- /dev/null
+++ b/pkgs/development/python-modules/pyfume/default.nix
@@ -0,0 +1,38 @@
+{ buildPythonPackage
+, fetchPypi
+, fst-pso
+, lib
+, numpy
+, pandas
+, scipy
+, simpful
+}:
+
+buildPythonPackage rec {
+  pname = "pyFUME";
+  version = "0.2.25";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-uD1IHFyNd9yv3eyHPZ4pg6X2+rLTY5sYsQysuIXbvfA=";
+  };
+
+  propagatedBuildInputs = [
+    fst-pso
+    numpy
+    pandas
+    scipy
+    simpful
+  ];
+
+  # has no tests
+  doCheck = false;
+  pythonImportsCheck = [ "pyfume" ];
+
+  meta = with lib; {
+    description = "Software to estimate fuzzy models from data using the Simpful library.";
+    license = licenses.gpl3;
+    homepage = "https://github.com/CaroFuchs/pyFUME";
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index aa0eac135255..d6a9e8271a15 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7243,6 +7243,8 @@ self: super: with self; {
 
   pyfreedompro = callPackage ../development/python-modules/pyfreedompro { };
 
+  pyfume = callPackage ../development/python-modules/pyfume { };
+
   pygments-style-github = callPackage ../development/python-modules/pygments-style-github { };
 
   pygti = callPackage ../development/python-modules/pygti { };
