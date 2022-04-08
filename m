From: "Panashe M. Fundira" <panashe@dropbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add python package deal
Date: Fri, 08 Apr 2022 18:22:48 +0000
Message-ID: <167911.patch.e22b6a70b41c@nixpkgs.nixlore.dev>
In-Reply-To: <167911@nixpkgs.nixlore.dev>
References: <167911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167911/commits/e22b6a70b41c9d1e07d8178faa6722cf64da529b
X-GitHub-Login: munyari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/deal/default.nix           | 23 +++++++++++++++++++
 .../python-modules/vaa/default.nix            | 20 ++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++++
 3 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/deal/default.nix
 create mode 100644 pkgs/development/python-modules/vaa/default.nix

diff --git a/pkgs/development/python-modules/deal/default.nix b/pkgs/development/python-modules/deal/default.nix
new file mode 100644
index 000000000000..b4bad15011b3
--- /dev/null
+++ b/pkgs/development/python-modules/deal/default.nix
@@ -0,0 +1,23 @@
+{ lib, fetchPypi, buildPythonPackage, pythonOlder, astroid, vaa, hypothesis }:
+
+buildPythonPackage rec {
+  pname = "deal";
+  version = "4.21.1";
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    inherit version pname;
+    sha256 = "sha256-ARZRh2Ve3EaVg2FDSfdlSkrKv7GLpB2gx/NLeB54mP4=";
+  };
+
+  doCheck = false;
+
+  propagatedBuildInputs = [ vaa astroid hypothesis ];
+
+  meta = with lib; {
+    description =
+      "Deal is a Python library for design by contract (DbC) programming.";
+    homepage = "https://github.com/life4/deal";
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/development/python-modules/vaa/default.nix b/pkgs/development/python-modules/vaa/default.nix
new file mode 100644
index 000000000000..2a12e1859741
--- /dev/null
+++ b/pkgs/development/python-modules/vaa/default.nix
@@ -0,0 +1,20 @@
+{ lib, fetchPypi, buildPythonPackage, pythonOlder }:
+
+buildPythonPackage rec {
+  pname = "vaa";
+  version = "0.2.1";
+
+  src = fetchPypi {
+    inherit version pname;
+    sha256 = "sha256-VaRBnYsJSqz/uC10iwmr5co1/mA2devat1cTc+fTv4o=";
+  };
+
+  doCheck = false;
+
+  meta = with lib; {
+    description =
+      "Validators Adapter. The common interface for all validators in deal.";
+    homepage = "https://github.com/life4/vaa";
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b908f6888290..e6ce3c49ca97 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2094,6 +2094,8 @@ in {
 
   ddt = callPackage ../development/python-modules/ddt { };
 
+  deal = callPackage ../development/python-modules/deal { };
+
   deap = callPackage ../development/python-modules/deap { };
 
   debian = callPackage ../development/python-modules/debian { };
@@ -10511,6 +10513,8 @@ in {
     inherit (pkgs.darwin.apple_sdk.frameworks) ApplicationServices CoreServices;
   };
 
+  vaa = callPackage ../development/python-modules/vaa { };
+
   validate-email = callPackage ../development/python-modules/validate-email { };
 
   validators = callPackage ../development/python-modules/validators { };
