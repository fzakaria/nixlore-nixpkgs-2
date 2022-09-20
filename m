From: "joachimschmidt557" <joachim.schmidt557@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pyvows: init at 3.0.0
Date: Tue, 20 Sep 2022 14:01:21 +0000
Message-ID: <192081.patch.add622aa3c47@nixpkgs.nixlore.dev>
In-Reply-To: <192081@nixpkgs.nixlore.dev>
References: <192081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192081/commits/add622aa3c47bd40970d1a21a53d29ec273e84ba
X-GitHub-Login: joachimschmidt557
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyvows/default.nix         | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyvows/default.nix

diff --git a/pkgs/development/python-modules/pyvows/default.nix b/pkgs/development/python-modules/pyvows/default.nix
new file mode 100644
index 000000000000..bacc70b7187d
--- /dev/null
+++ b/pkgs/development/python-modules/pyvows/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  gevent,
+  preggy,
+  python,
+  pythonOlder,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pyvows";
+  version = "3.0.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    pname = "pyVows";
+    inherit version;
+    hash = "sha256-2+4umWLNkbFlCpfFwX0FA2N0zOZhst/YM4ozBfXoaMI=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    gevent
+    preggy
+  ];
+
+  pythonImportsCheck = [ "pyvows" ];
+
+  checkPhase = ''
+    ${python.interpreter} pyvows/cli.py tests/
+  '';
+
+  meta = {
+    description = "BDD test engine based on Vows.js";
+    homepage = "https://github.com/heynemann/pyvows";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ joachimschmidt557 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f3e04032c2d9..97b425835c21 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13717,6 +13717,8 @@ self: super: with self; {
 
   pyvoro = callPackage ../development/python-modules/pyvoro { };
 
+  pyvows = callPackage ../development/python-modules/pyvows { };
+
   pywal = callPackage ../development/python-modules/pywal { };
 
   pywatchman = callPackage ../development/python-modules/pywatchman { };
