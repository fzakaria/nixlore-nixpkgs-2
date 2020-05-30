From: "Moritz Schaefer" <mail@moritzs.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] pybedtools: 0.8.1
Date: Sat, 30 May 2020 12:22:32 +0000
Message-ID: <89213.patch.953a1cc67f4d@nixpkgs.nixlore.dev>
In-Reply-To: <89213@nixpkgs.nixlore.dev>
References: <89213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89213/commits/953a1cc67f4d33c197bb469c389ba753392c1d71
X-GitHub-Login: moritzschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pybedtools/default.nix     | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/pybedtools/default.nix

diff --git a/pkgs/development/python-modules/pybedtools/default.nix b/pkgs/development/python-modules/pybedtools/default.nix
new file mode 100644
index 000000000000..40cdab1ddc1a
--- /dev/null
+++ b/pkgs/development/python-modules/pybedtools/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, buildPythonPackage, fetchPypi, numpy, pandas, pysam, six,
+  pytest, numpydoc, pathlib, psutil, pyyaml, sphinx, zlib
+}:
+buildPythonPackage rec {
+  version = "0.8.1";
+  pname = "pybedtools";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "c035e078617f94720eb627e20c91f2377a7bd9158a137872a6ac88f800898593";
+  };
+
+  checkInputs = [ pytest numpydoc pathlib psutil pyyaml sphinx ];
+  propagatedBuildInputs = [ numpy pandas pysam six zlib ];
+
+  checkPhase = ''
+    pytest -v -doctest-modules
+  '';
+
+  # Tests require extra dependencies
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/daler/pybedtools";
+    description = "Python wrapper -- and more -- for Aaron Quinlan's BEDTools (bioinformatics tools) http://daler.github.io/pybedtools";
+    license = licenses.gpl2;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cd0bececa5e5..7605908dab99 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7424,6 +7424,8 @@ in {
   gffutils = callPackage ../development/python-modules/gffutils { };
 
   scikit-plot = callPackage ../development/python-modules/scikit-plot { };
+
+  pybedtools = callPackage ../development/python-modules/pybedtools { };
 });
 
 in fix' (extends overrides packages)
