From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.bless: init at 0.2.4
Date: Thu, 18 Aug 2022 19:44:54 +0000
Message-ID: <187335.patch.b1fb66a624bd@nixpkgs.nixlore.dev>
In-Reply-To: <187335@nixpkgs.nixlore.dev>
References: <187335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187335/commits/b1fb66a624bd19c1ce2558c518d09da84fd27a4e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bless/default.nix          | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/bless/default.nix

diff --git a/pkgs/development/python-modules/bless/default.nix b/pkgs/development/python-modules/bless/default.nix
new file mode 100644
index 000000000000..1bb92c410d8d
--- /dev/null
+++ b/pkgs/development/python-modules/bless/default.nix
@@ -0,0 +1,45 @@
+{ lib
+, aioconsole
+, bleak
+, buildPythonPackage
+, fetchFromGitHub
+, numpy
+, pytestCheckHook
+, pythonOlder
+}:
+
+buildPythonPackage rec {
+  pname = "bless";
+  version = "0.2.4";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "kevincar";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-lC1M6/9uawi4KpcK4/fAygENa9rZv9c7qCVdsZYtl5Q=";
+  };
+
+  propagatedBuildInputs = [
+    bleak
+  ];
+
+  checkInputs = [
+    aioconsole
+    numpy
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "bless"
+  ];
+
+  meta = with lib; {
+    description = "Library for creating a BLE Generic Attribute Profile (GATT) server";
+    homepage = "https://github.com/kevincar/bless";
+    license = licenses.mit;
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 53b1d402a3b1..18e67dbcdbef 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1363,6 +1363,8 @@ in {
 
   blebox-uniapi = callPackage ../development/python-modules/blebox-uniapi { };
 
+  bless = callPackage ../development/python-modules/bless { };
+
   blessed = callPackage ../development/python-modules/blessed { };
 
   blessings = callPackage ../development/python-modules/blessings { };
