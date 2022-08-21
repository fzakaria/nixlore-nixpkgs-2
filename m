From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python310Packages.pyric: init at 0.1.6
Date: Sun, 21 Aug 2022 09:13:12 +0000
Message-ID: <187705.patch.08c4e5c4dabc@nixpkgs.nixlore.dev>
In-Reply-To: <187705@nixpkgs.nixlore.dev>
References: <187705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187705/commits/08c4e5c4dabc806383a7e99ea937470379ebb0eb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyric/default.nix          | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyric/default.nix

diff --git a/pkgs/development/python-modules/pyric/default.nix b/pkgs/development/python-modules/pyric/default.nix
new file mode 100644
index 000000000000..19eb1c06515c
--- /dev/null
+++ b/pkgs/development/python-modules/pyric/default.nix
@@ -0,0 +1,34 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+}:
+
+buildPythonPackage rec {
+  pname = "pyric";
+  version = "0.1.6";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "wraith-wireless";
+    repo = pname;
+    rev = version;
+    hash = "sha256-NAuGgYViMYxzJDQw666cT1WaaNNKh3Ik/tNYJ/tPjbY=";
+  };
+
+  # Tests are outdated
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "pyric"
+  ];
+
+  meta = with lib; {
+    description = "Python Radio Interface Controller";
+    homepage = "https://github.com/wraith-wireless/PyRIC";
+    license = with licenses; [ gpl3Plus ];
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9ce3dca2f6df..0ddf53c6654e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8228,6 +8228,8 @@ in {
 
   pyres = callPackage ../development/python-modules/pyres { };
 
+  pyric = callPackage ../development/python-modules/pyric { };
+
   pyrisco = callPackage ../development/python-modules/pyrisco { };
 
   pyrituals = callPackage ../development/python-modules/pyrituals { };
