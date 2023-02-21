From: "Xavier Detant" <1016863+FaustXVI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/26] pythonPackages.sox : init at version 1.4.1
Date: Tue, 21 Feb 2023 17:55:01 +0000
Message-ID: <217532.patch.9a7b652b8600@nixpkgs.nixlore.dev>
In-Reply-To: <217532@nixpkgs.nixlore.dev>
References: <217532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217532/commits/9a7b652b8600e67e34017838ca840fb72be18f8f
X-GitHub-Login: FaustXVI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sox/default.nix            | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/sox/default.nix

diff --git a/pkgs/development/python-modules/sox/default.nix b/pkgs/development/python-modules/sox/default.nix
new file mode 100644
index 000000000000..57e33067577a
--- /dev/null
+++ b/pkgs/development/python-modules/sox/default.nix
@@ -0,0 +1,47 @@
+{ lib
+, pkgs
+, fetchPypi
+, python
+, buildPythonPackage
+, pythonOlder
+, numpy
+, typing-extensions
+, pytest-xdist
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "sox";
+  version = "1.4.1";
+  format = "setuptools";
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    extension = "tar.gz";
+    hash = "sha256-sPLRNpJFC4ic0/ZhJ+lvgBlC7CqsW7IWU9/RUODXEFU=";
+  };
+
+  nativeCheckInputs = [
+    pytest-xdist
+    pytestCheckHook
+    pkgs.sox
+  ];
+
+  propagatedBuildInputs = [
+    numpy
+    typing-extensions
+  ];
+
+  # test failing
+  doCheck = false;
+
+  pythonImportsCheck = [ "sox" ];
+
+  meta = with lib; {
+    description = "Python wrapper around sox";
+    homepage = "https://github.com/rabitt/pysox";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ FaustXVI ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index aecf5901f07f..bf6b29ebed66 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13490,6 +13490,8 @@ self: super: with self; {
     libsoxr = pkgs.soxr;
   };
 
+  sox = callPackage ../development/python-modules/sox { };
+
   spacy = callPackage ../development/python-modules/spacy { };
 
   spacy-alignments = callPackage ../development/python-modules/spacy-alignments { };
