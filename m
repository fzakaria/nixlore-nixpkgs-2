From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.pyduotecno: init at 2023.8.3
Date: Mon, 21 Aug 2023 21:19:02 +0000
Message-ID: <250623.patch.6104a9ef2499@nixpkgs.nixlore.dev>
In-Reply-To: <250623@nixpkgs.nixlore.dev>
References: <250623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250623/commits/6104a9ef2499479a2b3b7798c54c649600045a1d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module to interact with Duotecno IP interfaces
https://github.com/Cereal2nd/pyDuotecno
---
 .../python-modules/pyduotecno/default.nix     | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyduotecno/default.nix

diff --git a/pkgs/development/python-modules/pyduotecno/default.nix b/pkgs/development/python-modules/pyduotecno/default.nix
new file mode 100644
index 0000000000000..a8d7dbb16c5da
--- /dev/null
+++ b/pkgs/development/python-modules/pyduotecno/default.nix
@@ -0,0 +1,42 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, setuptools
+, wheel
+}:
+
+buildPythonPackage rec {
+  pname = "pyduotecno";
+  version = "2023.8.3";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchFromGitHub {
+    owner = "Cereal2nd";
+    repo = "pyDuotecno";
+    rev = "refs/tags/${version}";
+    hash = "sha256-zqaW6iQe982BgxaxeeRFTJ/a2nySGoSW4sxKmNxbKQc=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+    wheel
+  ];
+
+  # Module has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "duotecno"
+  ];
+
+  meta = with lib; {
+    description = "Module to interact with Duotecno IP interfaces";
+    homepage = "https://github.com/Cereal2nd/pyDuotecno";
+    changelog = "https://github.com/Cereal2nd/pyDuotecno/releases/tag/${version}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9e5bd99704fa9..a7536142d1344 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8903,6 +8903,8 @@ self: super: with self; {
 
   pyduke-energy = callPackage ../development/python-modules/pyduke-energy { };
 
+  pyduotecno = callPackage ../development/python-modules/pyduotecno { };
+
   pydy = callPackage ../development/python-modules/pydy { };
 
   pydyf = callPackage ../development/python-modules/pydyf { };
