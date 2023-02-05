From: "Mateen Ulhaq" <mulhaq2005@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python310Packages.charcut: init at 1.1.1
Date: Sun, 05 Feb 2023 06:48:38 +0000
Message-ID: <214694.patch.ed08722ae13f@nixpkgs.nixlore.dev>
In-Reply-To: <214694@nixpkgs.nixlore.dev>
References: <214694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214694/commits/ed08722ae13ff720b883bb7b0ac9f26a8a992b97
X-GitHub-Login: YodaEmbedding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/charcut/default.nix        | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/charcut/default.nix

diff --git a/pkgs/development/python-modules/charcut/default.nix b/pkgs/development/python-modules/charcut/default.nix
new file mode 100644
index 000000000000..c07c31d8c5f7
--- /dev/null
+++ b/pkgs/development/python-modules/charcut/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pytestCheckHook
+}:
+
+buildPythonPackage
+rec {
+  pname = "charcut";
+  version = "1.1.1";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-oWmszWGvvFF1to/AKQXV2iBFAUIIL6Fxk0xV3CgS1qs=";
+  };
+
+  propagatedBuildInputs = [
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "charcut"
+  ];
+
+  meta = with lib; {
+    description = "Character-based MT evaluation and difference highlighting";
+    homepage = "https://github.com/BramVanroy/CharCut";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ YodaEmbedding ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2464a4d153b4..d2145d7e12b1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1685,6 +1685,8 @@ self: super: with self; {
 
   characteristic = callPackage ../development/python-modules/characteristic { };
 
+  charcut = callPackage ../development/python-modules/charcut { };
+
   chardet = callPackage ../development/python-modules/chardet { };
 
   charset-normalizer = callPackage ../development/python-modules/charset-normalizer { };
