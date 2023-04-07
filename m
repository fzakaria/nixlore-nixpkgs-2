From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.dicomweb-client: init at 0.59.1
Date: Fri, 07 Apr 2023 03:30:12 +0000
Message-ID: <225094.patch.414ea01831c0@nixpkgs.nixlore.dev>
In-Reply-To: <225094@nixpkgs.nixlore.dev>
References: <225094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225094/commits/414ea01831c08f936959984336ceb82aa7e2519d
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dicomweb-client/default.nix               | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/dicomweb-client/default.nix

diff --git a/pkgs/development/python-modules/dicomweb-client/default.nix b/pkgs/development/python-modules/dicomweb-client/default.nix
new file mode 100644
index 000000000000..1a4f528ec11e
--- /dev/null
+++ b/pkgs/development/python-modules/dicomweb-client/default.nix
@@ -0,0 +1,51 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, pytestCheckHook
+, pytest-localserver
+, numpy
+, pillow
+, pydicom
+, requests
+, retrying
+}:
+
+buildPythonPackage rec {
+  pname = "dicomweb-client";
+  version = "0.59.1";
+  disabled = pythonOlder "3.6";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "ImagingDataCommons";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    hash = "sha256-h9gFCBmutTGNJ3wP2AGPfiUtA49yywUlNKiSh/x9kFE=";
+  };
+
+  propagatedBuildInputs = [
+    numpy
+    pillow
+    pydicom
+    requests
+    retrying
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-localserver
+  ];
+
+  pythonImportsCheck = [
+    "dicomweb_client"
+  ];
+
+  meta = with lib; {
+    description = "Python client for DICOMweb RESTful services";
+    homepage = "https://dicomweb-client.readthedocs.io";
+    license = licenses.mit;
+    maintainers = with maintainers; [ bcdarwin ];
+    mainProgram = "dicomweb_client";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f2bb3202f356..70f045b0e9dd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2456,6 +2456,8 @@ self: super: with self; {
 
   dicom-numpy = callPackage ../development/python-modules/dicom-numpy { };
 
+  dicomweb-client = callPackage ../development/python-modules/dicomweb-client { };
+
   dict2xml = callPackage ../development/python-modules/dict2xml { };
 
   dictdiffer = callPackage ../development/python-modules/dictdiffer { };
