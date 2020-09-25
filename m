From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3.pkgs.dbus-deviation: init at 0.6.0
Date: Fri, 25 Sep 2020 15:43:57 +0000
Message-ID: <98767.patch.395154b214ef@nixpkgs.nixlore.dev>
In-Reply-To: <98767@nixpkgs.nixlore.dev>
References: <98767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98767/commits/395154b214eff62450ad673deedd5755f1638e2f
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dbus-deviation/default.nix | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/dbus-deviation/default.nix

diff --git a/pkgs/development/python-modules/dbus-deviation/default.nix b/pkgs/development/python-modules/dbus-deviation/default.nix
new file mode 100644
index 000000000000..2e0d51ff54de
--- /dev/null
+++ b/pkgs/development/python-modules/dbus-deviation/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, lxml
+, setuptools-git
+, setuptools-pep8
+, sphinx
+}:
+
+buildPythonPackage rec {
+  pname = "dbus-deviation";
+  version = "0.6.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "023lkfvbrz3zv68p0qy0xk6r46d7nf4wifwqwmm3gn07d283rfyg";
+  };
+
+  propagatedBuildInputs = [
+    lxml
+  ];
+
+  nativeBuildInputs = [
+    setuptools-git
+    setuptools-pep8
+    sphinx
+  ];
+
+  meta = {
+    homepage = "https://pypi.org/project/dbus-deviation/";
+    description = "a project for parsing D-Bus introspection XML and processing it in various ways";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ doronbehar ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index af2ec27f733b..37f80f00f00b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1474,6 +1474,8 @@ in {
 
   dbus-python = callPackage ../development/python-modules/dbus { inherit (pkgs) dbus pkgconfig; };
 
+  dbus-deviation = callPackage ../development/python-modules/dbus-deviation { };
+
   dcmstack = callPackage ../development/python-modules/dcmstack { };
 
   ddt = callPackage ../development/python-modules/ddt { };
