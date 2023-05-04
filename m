From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.nfcpy: init at 1.0.4
Date: Thu, 04 May 2023 11:25:51 +0000
Message-ID: <229882.patch.540c7b84b6da@nixpkgs.nixlore.dev>
In-Reply-To: <229882@nixpkgs.nixlore.dev>
References: <229882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229882/commits/540c7b84b6daf602876cc13b9b8554cacb74e5ed
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ledgerblue/default.nix     |  8 ++-
 .../python-modules/nfcpy/default.nix          | 61 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 69 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/nfcpy/default.nix

diff --git a/pkgs/development/python-modules/ledgerblue/default.nix b/pkgs/development/python-modules/ledgerblue/default.nix
index d6b316b3db1f..ea89a9ac688f 100644
--- a/pkgs/development/python-modules/ledgerblue/default.nix
+++ b/pkgs/development/python-modules/ledgerblue/default.nix
@@ -1,9 +1,11 @@
 { lib
+, bleak
 , buildPythonPackage
 , ecpy
 , fetchPypi
 , future
 , hidapi
+, nfcpy
 , pillow
 , protobuf
 , pycrypto
@@ -16,20 +18,22 @@
 
 buildPythonPackage rec {
   pname = "ledgerblue";
-  version = "0.1.44";
+  version = "0.1.47";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-pOLpeej10G7Br8juTuQOSuCbhMjAP4aY0/JwnmJRblk=";
+    hash = "sha256-xe8ude2JzrdmJqwzqLlxRO697IjcGuQgGG6c3nQ/drg=";
   };
 
   propagatedBuildInputs = [
+    bleak
     ecpy
     future
     hidapi
+    nfcpy
     pillow
     protobuf
     pycrypto
diff --git a/pkgs/development/python-modules/nfcpy/default.nix b/pkgs/development/python-modules/nfcpy/default.nix
new file mode 100644
index 000000000000..bf5f538da33c
--- /dev/null
+++ b/pkgs/development/python-modules/nfcpy/default.nix
@@ -0,0 +1,61 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, libusb1
+, mock
+, ndeflib
+, pydes
+, pyserial
+, pytest-mock
+, pytestCheckHook
+, pythonOlder
+}:
+
+buildPythonPackage rec {
+  pname = "nfcpy";
+  version = "1.0.4";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "nfcpy";
+    repo = "nfcpy";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-HFWOCiz6ISfxEeC6KPKNKGZoHvFjFGUn7QJWnwvJKYw=";
+  };
+
+  propagatedBuildInputs = [
+    libusb1
+    ndeflib
+    pydes
+    pyserial
+  ];
+
+  nativeCheckInputs = [
+    mock
+    pytest-mock
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "nfc"
+  ];
+
+  disabledTestPaths = [
+    # AttributeError: 'NoneType' object has no attribute 'EC_KEY'
+    "tests/test_llcp_llc.py"
+    "tests/test_llcp_sec.py"
+    # Doesn't work on Hydra
+    "tests/test_clf_udp.py"
+  ];
+
+  meta = with lib; {
+    description = "A Python module to read/write NFC tags or communicate with another NFC device";
+    homepage = "https://github.com/nfcpy/nfcpy";
+    changelog = "https://github.com/nfcpy/nfcpy/blob/v${version}/HISTORY.rst";
+    license = licenses.eupl11;
+    maintainers = with maintainers; [ fab ];
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7e18d1cd6032..a519ef815bb1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6566,6 +6566,8 @@ self: super: with self; {
 
   nextdns = callPackage ../development/python-modules/nextdns { };
 
+  nfcpy = callPackage ../development/python-modules/nfcpy { };
+
   nftables = toPythonModule (pkgs.nftables.override {
     python3 = python;
     withPython = true;
