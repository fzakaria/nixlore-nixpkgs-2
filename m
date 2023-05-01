From: "Raghav Sood" <r@raghavsood.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nfcpy: init at 1.0.4
Date: Mon, 01 May 2023 07:27:55 +0000
Message-ID: <229241.patch.75bdc61711e1@nixpkgs.nixlore.dev>
In-Reply-To: <229241@nixpkgs.nixlore.dev>
References: <229241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229241/commits/75bdc61711e1b5144ce68d2a4899e4b5b048b798
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nfcpy/default.nix          | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/nfcpy/default.nix

diff --git a/pkgs/development/python-modules/nfcpy/default.nix b/pkgs/development/python-modules/nfcpy/default.nix
new file mode 100644
index 000000000000..e6e67ff261c6
--- /dev/null
+++ b/pkgs/development/python-modules/nfcpy/default.nix
@@ -0,0 +1,42 @@
+{ lib
+, buildPythonPackage
+, libusb1
+, ndeflib
+, pydes
+, pyserial
+, pythonOlder
+, fetchPypi
+}:
+
+buildPythonPackage rec {
+  pname = "nfcpy";
+  version = "1.0.4";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-5b0I0BGeHZ6V0FIV+Diwe0TQO2Ua3dxSPMGjiJK4r2s=";
+  };
+
+  propagatedBuildInputs = [
+    libusb1
+    ndeflib
+    pydes
+    pyserial
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "nfc"
+  ];
+
+  meta = with lib; {
+    description = "Python module for Near Field Communication";
+    homepage = "https://github.com/nfcpy/nfcpy";
+    license = licenses.eupl11;
+    maintainers = with maintainers; [ RaghavSood ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f7d339a6e738..4d78036ea127 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6550,6 +6550,8 @@ self: super: with self; {
 
   nextdns = callPackage ../development/python-modules/nextdns { };
 
+  nfcpy = callPackage ../development/python-modules/nfcpy { };
+
   nftables = toPythonModule (pkgs.nftables.override {
     python3 = python;
     withPython = true;
