From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] python3Packages.padatious: init at 0.4.8
Date: Thu, 24 Feb 2022 00:29:31 +0000
Message-ID: <161596.patch.9145b96ed770@nixpkgs.nixlore.dev>
In-Reply-To: <161596@nixpkgs.nixlore.dev>
References: <161596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161596/commits/9145b96ed770a8962984548817d4b0c4cf10b0df
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/padatious/default.nix      | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/padatious/default.nix

diff --git a/pkgs/development/python-modules/padatious/default.nix b/pkgs/development/python-modules/padatious/default.nix
new file mode 100644
index 000000000000..1a33c0a6ad0c
--- /dev/null
+++ b/pkgs/development/python-modules/padatious/default.nix
@@ -0,0 +1,57 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+
+# runtime
+, fann2
+, padaos
+, xxhash
+
+# tests
+, pytestCheckHook
+}:
+
+let
+  pname = "padatious";
+  version = "0.4.8";
+in
+buildPythonPackage {
+  inherit pname version;
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "MycroftAI";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-1vn/UyDSqM//eeSJSMk0ADDGgvCN6ksqty+M5Z+dxwg=";
+  };
+
+  propagatedBuildInputs = [
+    fann2
+    padaos
+    xxhash
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # uses low timeouts
+    "test_train_timeout_subprocess"
+  ];
+
+  pythonImportsCheck = [
+    "padatious"
+  ];
+
+  meta = with lib; {
+    description = "A neural network intent parser";
+    longDescription = ''
+      An efficient and agile neural network intent parser. Padatious is
+      a core component of Mycroft AI.
+    '';
+    homepage = "https://github.com/MycroftAI/padatious";
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index af2ff63bec8d..780e9b766474 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5969,6 +5969,8 @@ in {
 
   padaos = callPackage ../development/python-modules/padaos { };
 
+  padatious = callPackage ../development/python-modules/padatious { };
+
   pafy = callPackage ../development/python-modules/pafy { };
 
   pagelabels = callPackage ../development/python-modules/pagelabels { };
