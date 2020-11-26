From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/16] python3Packages.pydata-sphinx-theme: init at 0.4.1
Date: Thu, 26 Nov 2020 14:06:16 +0000
Message-ID: <105036.patch.ee448ea9c390@nixpkgs.nixlore.dev>
In-Reply-To: <105036@nixpkgs.nixlore.dev>
References: <105036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105036/commits/ee448ea9c3906a76510017b50944aeb09380c915
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pydata-sphinx-theme/default.nix           | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/pydata-sphinx-theme/default.nix

diff --git a/pkgs/development/python-modules/pydata-sphinx-theme/default.nix b/pkgs/development/python-modules/pydata-sphinx-theme/default.nix
new file mode 100644
index 000000000000..7836846f885a
--- /dev/null
+++ b/pkgs/development/python-modules/pydata-sphinx-theme/default.nix
@@ -0,0 +1,28 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, sphinx
+, pythonOlder
+}:
+
+buildPythonPackage rec {
+  pname = "pydata-sphinx-theme";
+  version = "0.4.1";
+
+  disabled = pythonOlder "3.5";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "4e95d0dca0a64ba9471a89cdb6197cf8bb81b31f75ad0b7b6f0e85196fb7fe39";
+  };
+
+  propagatedBuildInputs = [
+    sphinx
+  ];
+
+  meta = with lib; {
+    description = "Bootstrap-based Sphinx theme from the PyData community";
+    homepage = https://github.com/pandas-dev/pydata-sphinx-theme;
+    license = licenses.bsd3;
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4fe84588971b..2a0238533860 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4621,6 +4621,8 @@ in {
 
   pkuseg = callPackage ../development/python-modules/pkuseg { };
 
+  pydata-sphinx-theme = callPackage ../development/python-modules/pydata-sphinx-theme { };
+
   python-csxcad = callPackage ../development/python-modules/python-csxcad { };
 
   python-openems = callPackage ../development/python-modules/python-openems { };
