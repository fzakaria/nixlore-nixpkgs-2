From: "bailey3039" <133086061+bailey3039@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] csv-cleaner-lite: init at 0.1.1
Date: Sun, 13 Dec 2026 08:34:19 +0000
Message-ID: <601743.patch.db5dbc62c10a@nixpkgs.nixlore.dev>
In-Reply-To: <601743@nixpkgs.nixlore.dev>
References: <601743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601743/commits/db5dbc62c10abd34f76baf0f69073cfae2368674
X-GitHub-Login: bailey3039
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/csv-cleaner-lite/package.nix | 26 ++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/cs/csv-cleaner-lite/package.nix

diff --git a/pkgs/by-name/cs/csv-cleaner-lite/package.nix b/pkgs/by-name/cs/csv-cleaner-lite/package.nix
new file mode 100644
index 000000000000..40b5134abbe1
--- /dev/null
+++ b/pkgs/by-name/cs/csv-cleaner-lite/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "csv-cleaner-lite";
+  version = "0.1.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "csv_cleaner_lite";
+    inherit (finalAttrs) version;
+    hash = "sha256-kHYdV0nzl15rHBH5EA0zHrXro63/73tLd+Jw9xIyBnI=";
+  };
+
+  build-system = [ python3Packages.setuptools ];
+
+  meta = {
+    homepage = "https://bailey3039.github.io/csv-cleaner-toolkit/";
+    description = "Clean a CSV file: trim whitespace, drop empty rows/columns, remove exact duplicates";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bailey3039 ];
+    mainProgram = "csv-cleaner-lite";
+  };
+})
