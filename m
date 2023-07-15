From: "Dennis Wuitz" <dennish@wuitz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/46] python3.pkgs.invoicegenerator: init at 1.1.0
Date: Sat, 15 Jul 2023 22:18:44 +0000
Message-ID: <243735.patch.1efd184fa09f@nixpkgs.nixlore.dev>
In-Reply-To: <243735@nixpkgs.nixlore.dev>
References: <243735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243735/commits/1efd184fa09f35a35257210b41162149d41e6289
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../invoicegenerator/default.nix              | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/invoicegenerator/default.nix

diff --git a/pkgs/development/python-modules/invoicegenerator/default.nix b/pkgs/development/python-modules/invoicegenerator/default.nix
new file mode 100644
index 000000000000..84de97db37ff
--- /dev/null
+++ b/pkgs/development/python-modules/invoicegenerator/default.nix
@@ -0,0 +1,56 @@
+{ lib
+, babel
+, buildPythonPackage
+, fetchFromGitHub
+, pillow
+, pythonOlder
+, reportlab
+, setuptools-scm
+}:
+
+buildPythonPackage rec {
+  pname = "invoicegenerator";
+  version = "1.1.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "by-cx";
+    repo = "invoicegenerator";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-NrsDeABxaKaEF7RdPH3Kj0eyzgm087qgv0otiyGkYgQ=";
+  };
+
+  # Remove dependency: qrplatba
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace "\"qrplatba>=0.3.3\"," ""
+  '';
+
+  nativeBuildInputs = [
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = [
+    babel
+    # addition build input for qrgen: qrplatba
+    pillow
+    reportlab
+  ];
+
+  # missing pkg "xmlunittest"
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "InvoiceGenerator"
+  ];
+
+  meta = with lib; {
+    description = "This is library to generate a simple invoices.";
+    homepage = "https://github.com/by-cx/InvoiceGenerator";
+    changelog = "https://github.com/by-cx/InvoiceGenerator/releases/tag/v${version}";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ derdennisop ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a3500ec5c408..fba7a26ba9da 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4798,6 +4798,8 @@ self: super: with self; {
 
   invocations = callPackage ../development/python-modules/invocations { };
 
+  invoicegenerator = callPackage ../development/python-modules/invoicegenerator { };
+
   invoke = callPackage ../development/python-modules/invoke { };
 
   iodata = callPackage ../development/python-modules/iodata { };
