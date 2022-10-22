From: "Peter Pentchev" <roam@ringlet.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] python3Packages.feature-check: init at 2.0.0
Date: Sat, 22 Oct 2022 23:02:13 +0000
Message-ID: <197288.patch.9e3bc31d16d7@nixpkgs.nixlore.dev>
In-Reply-To: <197288@nixpkgs.nixlore.dev>
References: <197288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197288/commits/9e3bc31d16d7bc71be3718309bf861832723f843
X-GitHub-Login: ppentchev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/feature-check/default.nix  | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/feature-check/default.nix

diff --git a/pkgs/development/python-modules/feature-check/default.nix b/pkgs/development/python-modules/feature-check/default.nix
new file mode 100644
index 000000000000..ff99fa0ba6f4
--- /dev/null
+++ b/pkgs/development/python-modules/feature-check/default.nix
@@ -0,0 +1,42 @@
+{ buildPythonPackage
+, fetchFromGitLab
+, lib
+, pyparsing
+, pytestCheckHook
+, setuptools
+}:
+
+let
+  feature-check = buildPythonPackage rec {
+    pname = "feature-check";
+    version = "2.0.0";
+    format = "pyproject";
+
+    src = fetchFromGitLab {
+      owner = "ppentchev";
+      repo = "feature-check";
+      rev = "release/${version}";
+      sha256 = "Qx3NGSVbgTZb6/VbsVWu4oaSusEuy81eW3lka/umu2E=";
+    };
+
+    sourceRoot = "source/python";
+
+    meta = with lib; {
+      homepage = "https://devel.ringlet.net/misc/feature-check/";
+      description = "Query a program for supported features";
+      license = licenses.bsd2;
+      maintainers = with maintainers; [ ppentchev ];
+    };
+
+    propagatedBuildInputs = [
+      pyparsing
+      setuptools
+    ];
+
+    checkInputs = [
+      pytestCheckHook
+    ];
+    pythonImportsCheck = [ "feature_check" ];
+  };
+in
+feature-check
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9969782ab9f9..9f39e7a54cdf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3482,6 +3482,8 @@ self: super: with self; {
 
   fe25519 = callPackage ../development/python-modules/fe25519 { };
 
+  feature-check = callPackage ../development/python-modules/feature-check { };
+
   feedgen = callPackage ../development/python-modules/feedgen { };
 
   feedgenerator = callPackage ../development/python-modules/feedgenerator {
