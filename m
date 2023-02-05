From: "Mateen Ulhaq" <mulhaq2005@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python310Packages.cer: init at 1.2.0
Date: Sun, 05 Feb 2023 06:48:39 +0000
Message-ID: <214694.patch.78d72249a384@nixpkgs.nixlore.dev>
In-Reply-To: <214694@nixpkgs.nixlore.dev>
References: <214694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214694/commits/78d72249a38412962dd9108ec0015a8e42cc4f91
X-GitHub-Login: YodaEmbedding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cer/default.nix            | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/cer/default.nix

diff --git a/pkgs/development/python-modules/cer/default.nix b/pkgs/development/python-modules/cer/default.nix
new file mode 100644
index 000000000000..4eedcfcc1813
--- /dev/null
+++ b/pkgs/development/python-modules/cer/default.nix
@@ -0,0 +1,37 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pytestCheckHook
+, levenshtein
+}:
+
+buildPythonPackage
+rec {
+  pname = "cer";
+  version = "1.2.0";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-SFy36i5suvyu0hR5Bb0Gw6VFPLqOWY/ltZdsYlulkE4=";
+  };
+
+  propagatedBuildInputs = [
+    levenshtein
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "cer"
+  ];
+
+  meta = with lib; {
+    description = "CharacTER: Translation Edit Rate on Character Level";
+    homepage = "https://github.com/BramVanroy/CharacTER";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ YodaEmbedding ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d2145d7e12b1..c565bb90f3b3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1619,6 +1619,8 @@ self: super: with self; {
 
   cepa = callPackage ../development/python-modules/cepa { };
 
+  cer = callPackage ../development/python-modules/cer { };
+
   cerberus = callPackage ../development/python-modules/cerberus { };
 
   cert-chain-resolver = callPackage ../development/python-modules/cert-chain-resolver { };
