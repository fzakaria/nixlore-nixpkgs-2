From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python310Packages.krb5: init at 0.4.1
Date: Tue, 22 Nov 2022 21:49:32 +0000
Message-ID: <202430.patch.53cd415b1f79@nixpkgs.nixlore.dev>
In-Reply-To: <202430@nixpkgs.nixlore.dev>
References: <202430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202430/commits/53cd415b1f7996d571fd60871ac5c764dbd7bde2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/krb5/default.nix           | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/krb5/default.nix

diff --git a/pkgs/development/python-modules/krb5/default.nix b/pkgs/development/python-modules/krb5/default.nix
new file mode 100644
index 000000000000..f8b28df50650
--- /dev/null
+++ b/pkgs/development/python-modules/krb5/default.nix
@@ -0,0 +1,48 @@
+{ lib
+, buildPythonPackage
+, cython
+, fetchFromGitHub
+, k5test
+, pkgs
+, pytestCheckHook
+, pythonOlder
+, which
+}:
+
+buildPythonPackage rec {
+  pname = "krb5";
+  version = "0.4.1";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "jborean93";
+    repo = "pykrb5";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-aifu99CDT/RtDmqIK3SAQATDCvbR9FvwRR2L3hYG0gs=";
+  };
+
+  nativeBuildInputs = [
+    cython
+    pkgs.krb5
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+    k5test
+    which
+  ];
+
+  pythonImportsCheck = [
+    "krb5"
+  ];
+
+  meta = with lib; {
+    description = "Kerberos API for Python";
+    homepage    = "https://github.com/jborean93/pykrb5";
+    changelog = "https://github.com/jborean93/pykrb5/releases/tag/v${version}";
+    license     = licenses.mit;
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 305185fbce3e..792007931fe2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5043,6 +5043,8 @@ self: super: with self; {
 
   korean-lunar-calendar = callPackage ../development/python-modules/korean-lunar-calendar { };
 
+  krb5 = callPackage ../development/python-modules/krb5 { };
+
   krakenex = callPackage ../development/python-modules/krakenex { };
 
   kubernetes = callPackage ../development/python-modules/kubernetes { };
