From: "bailey3039" <133086061+bailey3039@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] invoicesheet-lite: init at 0.1.0
Date: Sun, 13 Dec 2026 08:42:14 +0000
Message-ID: <601746.patch.577fc32087f7@nixpkgs.nixlore.dev>
In-Reply-To: <601746@nixpkgs.nixlore.dev>
References: <601746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601746/commits/577fc32087f7ceb3bfef3c04d87acf45f45f293c
X-GitHub-Login: bailey3039
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/invoicesheet-lite/package.nix | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/in/invoicesheet-lite/package.nix

diff --git a/pkgs/by-name/in/invoicesheet-lite/package.nix b/pkgs/by-name/in/invoicesheet-lite/package.nix
new file mode 100644
index 000000000000..9179d1dc266f
--- /dev/null
+++ b/pkgs/by-name/in/invoicesheet-lite/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "invoicesheet-lite";
+  version = "0.1.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "invoicesheet_lite";
+    inherit (finalAttrs) version;
+    hash = "sha256-/4N8n+pn0aENAPgcqLzG/OB0qIIuSj8o1LsKsd3ynhU=";
+  };
+
+  build-system = [ python3Packages.setuptools ];
+
+  dependencies = with python3Packages; [
+    openpyxl
+    pypdf
+  ];
+
+  pythonImportsCheck = [ "invoicesheet_lite" ];
+
+  meta = {
+    description = "Convert up to 10 invoice PDFs to an Excel workbook locally (free lite CLI)";
+    homepage = "https://github.com/bailey3039/invoicesheet";
+    license = lib.licenses.mit;
+    mainProgram = "invoicesheet-lite";
+    maintainers = with lib.maintainers; [ bailey3039 ];
+  };
+})
