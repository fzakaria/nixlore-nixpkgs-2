From: "Alexandre Acebedo" <alexandre@acebedo.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.trove-classifiers: init at 2022.12.22
Date: Sun, 01 Jan 2023 14:37:53 +0000
Message-ID: <208628.patch.99b2ddfa1be8@nixpkgs.nixlore.dev>
In-Reply-To: <208628@nixpkgs.nixlore.dev>
References: <208628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208628/commits/99b2ddfa1be8040b0aa26f55e50d3f3b16766dfc
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../trove-classifiers/default.nix             | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/trove-classifiers/default.nix

diff --git a/pkgs/development/python-modules/trove-classifiers/default.nix b/pkgs/development/python-modules/trove-classifiers/default.nix
new file mode 100644
index 000000000000..d48ad082d737
--- /dev/null
+++ b/pkgs/development/python-modules/trove-classifiers/default.nix
@@ -0,0 +1,37 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+, calver
+, pytest
+}:
+
+buildPythonPackage rec {
+  pname = "trove-classifiers";
+  version = "2022.12.22";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-/g/j8IWYcWGu4qWoU8fMfN9kUVxZZdV62Wj92Mw7A2I=";
+  };
+
+  buildInputs = [
+    pytest
+  ];
+
+  propagatedBuildInputs = [
+    calver
+  ];
+
+  pythonImportsCheck = [ "trove_classifiers" ];
+
+  meta = with lib; {
+    description = "Canonical source for classifiers on PyPI.";
+    homepage = "https://pypi.org/project/trove-classifiers/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ aacebedo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9cf195fda325..8cd4eb12a28b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11429,6 +11429,8 @@ self: super: with self; {
 
   troposphere = callPackage ../development/python-modules/troposphere { };
 
+  trove-classifiers = callPackage ../development/python-modules/trove-classifiers { };
+
   trueskill = callPackage ../development/python-modules/trueskill { };
 
   trustme = callPackage ../development/python-modules/trustme { };
