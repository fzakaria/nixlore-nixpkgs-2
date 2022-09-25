From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.temperusb: init at 1.6.0
Date: Sun, 25 Sep 2022 11:02:21 +0000
Message-ID: <192874.patch.39d4474dc542@nixpkgs.nixlore.dev>
In-Reply-To: <192874@nixpkgs.nixlore.dev>
References: <192874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192874/commits/39d4474dc542b4de0692e93587a01b617152f94b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/temperusb/default.nix      | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/temperusb/default.nix

diff --git a/pkgs/development/python-modules/temperusb/default.nix b/pkgs/development/python-modules/temperusb/default.nix
new file mode 100644
index 000000000000..929560167e76
--- /dev/null
+++ b/pkgs/development/python-modules/temperusb/default.nix
@@ -0,0 +1,37 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+, pyusb
+}:
+
+buildPythonPackage rec {
+  pname = "temperusb";
+  version = "1.6.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-enYhqtJnORKhBoZkZPISLCt9Ec5SN6txD3z0SXuPrQo=";
+  };
+
+  propagatedBuildInputs = [
+    pyusb
+  ];
+
+  # Module has no tests which are shipped and source is not tagged
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "temperusb"
+  ];
+
+  meta = with lib; {
+    description = "Library to read TEMPer USB HID devices";
+    homepage = "https://github.com/padelt/temper-python";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index eb4600bcaaec..a2a15f246daf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10774,6 +10774,8 @@ in {
 
   temescal = callPackage ../development/python-modules/temescal { };
 
+  temperusb = callPackage ../development/python-modules/temperusb { };
+
   tempest = callPackage ../development/python-modules/tempest { };
 
   tempita = callPackage ../development/python-modules/tempita { };
