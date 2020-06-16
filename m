From: "Josh Holland" <josh@inv.alid.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cfunits: init at 2.3.7
Date: Tue, 16 Jun 2020 13:30:10 +0000
Message-ID: <90606.patch.fb8ed438e859@nixpkgs.nixlore.dev>
In-Reply-To: <90606@nixpkgs.nixlore.dev>
References: <90606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90606/commits/fb8ed438e859ae25f3f70b25c2f04bd0b6babada
X-GitHub-Login: jshholland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cfunits/default.nix        | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/cfunits/default.nix

diff --git a/pkgs/development/python-modules/cfunits/default.nix b/pkgs/development/python-modules/cfunits/default.nix
new file mode 100644
index 000000000000..34afbbd7333a
--- /dev/null
+++ b/pkgs/development/python-modules/cfunits/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, buildPythonPackage, fetchPypi, python, cftime, numpy, udunits }:
+buildPythonPackage rec {
+  pname = "cfunits";
+  version = "3.2.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0b5bq0zzgkfh1ih2q439gfd95rh7mb3r6y7al7f3lv0cnalslbbm";
+  };
+
+  postPatch = ''
+    substituteInPlace cfunits/units.py \
+      --replace "_libpath = ctypes.util.find_library('udunits2')" "_libpath = '${udunits}/lib/libudunits2.so.0'"
+  '';
+
+  checkPhase = ''
+    cd cfunits
+    ${python.interpreter} test/run_tests.py
+  '';
+
+  propagatedBuildInputs = [ cftime numpy udunits ];
+
+  meta = with stdenv.lib; {
+    description = "Interface to UNIDATA's UDUNITS-2 library with CF extensions";
+    homepage = "https://ncas-cms.github.io/cfunits/";
+    license = licenses.mit;
+    maintainers = [ maintainers.jshholland ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dfa493883041..65c778589e76 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1632,6 +1632,8 @@ in {
 
   cftime = callPackage ../development/python-modules/cftime { };
 
+  cfunits = callPackage ../development/python-modules/cfunits { };
+
   cgen = callPackage ../development/python-modules/cgen { };
 
   cgroup-utils = callPackage ../development/python-modules/cgroup-utils { };
