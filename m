From: "t4ccer" <t4ccer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.cose: init at 1.0.1
Date: Thu, 31 Aug 2023 03:06:05 +0000
Message-ID: <252483.patch.35e66ea4f690@nixpkgs.nixlore.dev>
In-Reply-To: <252483@nixpkgs.nixlore.dev>
References: <252483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252483/commits/35e66ea4f690fd54b78d01e2ded2d32e7c04e5c8
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cose/default.nix           | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/cose/default.nix

diff --git a/pkgs/development/python-modules/cose/default.nix b/pkgs/development/python-modules/cose/default.nix
new file mode 100644
index 0000000000000..c591677b53160
--- /dev/null
+++ b/pkgs/development/python-modules/cose/default.nix
@@ -0,0 +1,43 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+# Python deps
+, attrs
+, cbor2
+, certvalidator
+, cryptography
+, ecdsa
+, setuptools
+}:
+
+buildPythonPackage rec {
+  pname = "cose";
+  version = "1.0.1";
+
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "TimothyClaeys";
+    repo = "pycose";
+    rev = "v${version}";
+    hash = "sha256-8d6HebWlSKgx7dmOnT7ZZ5mrMfg6mNWhz1hHPv75XF4=";
+  };
+
+  propagatedBuildInputs = [
+    attrs
+    cbor2
+    certvalidator
+    cryptography
+    ecdsa
+    setuptools
+  ];
+
+  pythonImportsCheck = [ "pycose" ];
+
+  meta = with lib; {
+    description = "A Python implementation of the COSE specification";
+    homepage = "https://github.com/TimothyClaeys/pycose";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ t4ccer ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2403280c6814c..0dffd99b77619 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2201,6 +2201,8 @@ self: super: with self; {
 
   corsair-scan = callPackage ../development/python-modules/corsair-scan { };
 
+  cose = callPackage ../development/python-modules/cose { };
+
   cot = callPackage ../development/python-modules/cot { };
 
   covCore = callPackage ../development/python-modules/cov-core { };
