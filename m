From: "Moritz Schaefer" <mail@moritzs.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] Add gffutils python package
Date: Sat, 30 May 2020 12:22:30 +0000
Message-ID: <89213.patch.01211cca23d6@nixpkgs.nixlore.dev>
In-Reply-To: <89213@nixpkgs.nixlore.dev>
References: <89213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89213/commits/01211cca23d6e09aeebd7f3c282592657a7543f7
X-GitHub-Login: moritzschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gffutils/default.nix       | 26 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/python-modules/gffutils/default.nix

diff --git a/pkgs/development/python-modules/gffutils/default.nix b/pkgs/development/python-modules/gffutils/default.nix
new file mode 100644
index 000000000000..cced12f2425c
--- /dev/null
+++ b/pkgs/development/python-modules/gffutils/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, buildPythonPackage, fetchPypi
+, pyfaidx, six, argh, argcomplete, simplejson }:
+buildPythonPackage rec {
+  version = "0.10.1";
+  pname = "gffutils";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "a8fc39006d7aa353147238160640e2210b168f7849cb99896be3fc9441e351cb";
+  };
+
+  checkInputs = [ ];
+  propagatedBuildInputs = [ pyfaidx six argh argcomplete simplejson ];
+
+  checkPhase = ''
+  '';
+
+  # Tests require extra dependencies
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/daler/gffutils";
+    description = "GFF and GTF file manipulation and interconversion http://daler.github.io/gffutils";
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3256c15d9ddd..130228edfb42 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7420,6 +7420,8 @@ in {
   tinytimer = callPackage ../development/python-modules/tinytimer { };
 
   pyensembl = callPackage ../development/python-modules/pyensembl { };
+
+  gffutils = callPackage ../development/python-modules/gffutils { };
 });
 
 in fix' (extends overrides packages)
