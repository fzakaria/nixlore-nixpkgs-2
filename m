From: "toastal" <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.sphinxcontrib-details-directive: init at 0.1.0
Date: Tue, 11 Jul 2023 18:06:28 +0000
Message-ID: <242895.patch.d9028822ecda@nixpkgs.nixlore.dev>
In-Reply-To: <242895@nixpkgs.nixlore.dev>
References: <242895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242895/commits/d9028822ecda4c2013dbec5076b152aa58019aca
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/sphinxcontrib-details-directive/default.nix

diff --git a/pkgs/development/python-modules/sphinxcontrib-details-directive/default.nix b/pkgs/development/python-modules/sphinxcontrib-details-directive/default.nix
new file mode 100644
index 000000000000..4d475c7084be
--- /dev/null
+++ b/pkgs/development/python-modules/sphinxcontrib-details-directive/default.nix
@@ -0,0 +1,34 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, sphinx
+}:
+
+buildPythonPackage rec {
+  pname = "sphinxcontrib-details-directive";
+  version = "0.1.0";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "eL1qZ/eGohhoq/DmpZczQNfnpv1xsYkN6chW+Sh3s4s=";
+  };
+
+  propagatedBuildInputs = [
+    sphinx
+  ];
+
+  pythonImportsCheck = [ "sphinxcontrib.details.directive" ];
+
+  meta = with lib; {
+    description = "details+summary directive for Sphinx";
+    longDescription = ''
+      It enables details directive as an element to represent <details> element
+      in HTML output. It will be converted into mere paragraphs in other output
+      formats.
+    '';
+    homepage = "https://github.com/sphinx-contrib/sphinxcontrib-details-directive";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ toastal ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index db57e37fba1f..c32c9495c9c3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11763,6 +11763,8 @@ self: super: with self; {
 
   sphinxcontrib-confluencebuilder = callPackage ../development/python-modules/sphinxcontrib-confluencebuilder { };
 
+  sphinxcontrib-details-directive = callPackage ../development/python-modules/sphinxcontrib-details-directive  { };
+
   sphinxcontrib-devhelp = callPackage ../development/python-modules/sphinxcontrib-devhelp { };
 
   sphinxcontrib-excel-table = callPackage ../development/python-modules/sphinxcontrib-excel-table { };
