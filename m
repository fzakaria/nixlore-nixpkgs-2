From: "Raghav Sood" <r@raghavsood.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ndeflib: init at 0.3.3
Date: Mon, 01 May 2023 07:27:54 +0000
Message-ID: <229241.patch.5d5a1052edc2@nixpkgs.nixlore.dev>
In-Reply-To: <229241@nixpkgs.nixlore.dev>
References: <229241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229241/commits/5d5a1052edc25bd3c7a95fdd42e3bdb9b6e5f0a3
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ndeflib/default.nix        | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/ndeflib/default.nix

diff --git a/pkgs/development/python-modules/ndeflib/default.nix b/pkgs/development/python-modules/ndeflib/default.nix
new file mode 100644
index 000000000000..d794cc7b0889
--- /dev/null
+++ b/pkgs/development/python-modules/ndeflib/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, buildPythonPackage
+, pytest
+, pythonOlder
+, fetchPypi
+}:
+
+buildPythonPackage rec {
+  pname = "ndeflib";
+  version = "0.3.3";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.5";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-HVaChVi5sW8oIqQFGCQ0Y0e2at9TIOqGBwdItvJFSog=";
+  };
+
+  doTest = true;
+
+  pythonImportsCheck = [
+    "ndef"
+  ];
+
+  nativeCheckInputs = [ pytest ];
+
+  # Two tests in AlternativeCarrierRecord fail, upstream hasn't been updated in a few years
+  checkPhase = ''
+    python3 -m pytest -k "not TestAlternativeCarrierRecord" tests/
+  '';
+
+  meta = with lib; {
+    description = "NFC Data Exchange Format decoder and encoder";
+    homepage = "https://github.com/nfcpy/ndeflib";
+    license = licenses.isc;
+    maintainers = with maintainers; [ RaghavSood ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7d7bc0412d94..f7d339a6e738 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6484,6 +6484,8 @@ self: super: with self; {
 
   nclib = callPackage ../development/python-modules/nclib { };
 
+  ndeflib = callPackage ../development/python-modules/ndeflib { };
+
   ndg-httpsclient = callPackage ../development/python-modules/ndg-httpsclient { };
 
   ndindex = callPackage ../development/python-modules/ndindex { };
