From: "Emily Trau" <me@angus.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python2Packages.openpyxl: init at 2.6.4
Date: Tue, 02 Aug 2022 09:25:50 +0000
Message-ID: <184782.patch.835fda8ad8de@nixpkgs.nixlore.dev>
In-Reply-To: <184782@nixpkgs.nixlore.dev>
References: <184782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184782/commits/835fda8ad8dec22cc945ef5b7c091fd04234c905
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python2-modules/openpyxl/default.nix      | 39 +++++++++++++++++++
 pkgs/top-level/python2-packages.nix           |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python2-modules/openpyxl/default.nix

diff --git a/pkgs/development/python2-modules/openpyxl/default.nix b/pkgs/development/python2-modules/openpyxl/default.nix
new file mode 100644
index 000000000000..86f59a630750
--- /dev/null
+++ b/pkgs/development/python2-modules/openpyxl/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pytest
+, jdcal
+, et_xmlfile
+, lxml
+}:
+
+buildPythonPackage rec {
+  pname = "openpyxl";
+  version = "2.6.4";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1qzjj8nwj4dn0mhq1j64f136afiqqb81lvqiikipz3g1g0b80lqx";
+  };
+
+  checkInputs = [ pytest ];
+  propagatedBuildInputs = [ jdcal et_xmlfile lxml ];
+
+  postPatch = ''
+    # LICENSE.rst is missing, and setup.cfg currently doesn't contain anything useful anyway
+    # This should likely be removed in the next update
+    rm setup.cfg
+  '';
+
+  # Tests are not included in archive.
+  # https://bitbucket.org/openpyxl/openpyxl/issues/610
+  doCheck = false;
+  pythonImportsCheck = [ "openpyxl" ];
+
+  meta = {
+    description = "A Python library to read/write Excel 2007 xlsx/xlsm files";
+    homepage = "https://openpyxl.readthedocs.org";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ lihop emilytrau ];
+  };
+}
diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
index 717c16785704..18656bca2cbd 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -62,6 +62,8 @@ with self; with super; {
 
   numpy = callPackage ../development/python2-modules/numpy { };
 
+  openpyxl = callPackage ../development/python2-modules/openpyxl { };
+
   packaging = callPackage ../development/python2-modules/packaging { };
 
   pillow = callPackage ../development/python2-modules/pillow {
