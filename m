From: "Peter Pentchev" <roam@ringlet.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] python3Packages.cfg_diag: init at 0.4.0
Date: Sat, 22 Oct 2022 23:02:10 +0000
Message-ID: <197288.patch.c53f3cebb4bc@nixpkgs.nixlore.dev>
In-Reply-To: <197288@nixpkgs.nixlore.dev>
References: <197288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197288/commits/c53f3cebb4bce144a1d17e62fa74b2774e498e42
X-GitHub-Login: ppentchev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cfg_diag/default.nix       | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/cfg_diag/default.nix

diff --git a/pkgs/development/python-modules/cfg_diag/default.nix b/pkgs/development/python-modules/cfg_diag/default.nix
new file mode 100644
index 000000000000..60dd1b8f6627
--- /dev/null
+++ b/pkgs/development/python-modules/cfg_diag/default.nix
@@ -0,0 +1,38 @@
+{ buildPythonPackage
+, fetchFromGitHub
+, lib
+, pytestCheckHook
+, setuptools
+}:
+
+let
+  cfg_diag = buildPythonPackage rec {
+    pname = "cfg_diag";
+    version = "0.4.0";
+    format = "pyproject";
+
+    src = fetchFromGitHub {
+      owner = "storpool";
+      repo = "python-cfg_diag";
+      rev = "release/${version}";
+      sha256 = "y9g/0JzbeF1gab/HaTfKj1AtAdcY6LO1aeEn+A2Ms/s=";
+    };
+
+    meta = with lib; {
+      homepage = "https://github.com/storpool/python-cfg_diag";
+      description = "A common configuration-storage class with a .diag() method";
+      license = licenses.bsd2;
+      maintainers = with maintainers; [ ppentchev ];
+    };
+
+    propagatedBuildInputs = [
+      setuptools
+    ];
+
+    checkInputs = [
+      pytestCheckHook
+    ];
+    pythonImportsCheck = [ "cfg_diag" ];
+  };
+in
+cfg_diag
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1fe24391f07c..9e9e2fb7083d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1719,6 +1719,8 @@ self: super: with self; {
 
   cfgv = callPackage ../development/python-modules/cfgv { };
 
+  cfg_diag = callPackage ../development/python-modules/cfg_diag { };
+
   cfn-flip = callPackage ../development/python-modules/cfn-flip { };
 
   cfn-lint = callPackage ../development/python-modules/cfn-lint { };
