From: "Payas Relekar" <relekarpayas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] js2py: init at 0.71
Date: Thu, 05 Aug 2021 15:23:59 +0000
Message-ID: <132796.patch.1e5a4f5a300b@nixpkgs.nixlore.dev>
In-Reply-To: <132796@nixpkgs.nixlore.dev>
References: <132796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132796/commits/1e5a4f5a300b9a0f36dd7993df5ce82ee4312abc
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/js2py/default.nix          | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/js2py/default.nix

diff --git a/pkgs/development/python-modules/js2py/default.nix b/pkgs/development/python-modules/js2py/default.nix
new file mode 100644
index 000000000000..e4515f294b49
--- /dev/null
+++ b/pkgs/development/python-modules/js2py/default.nix
@@ -0,0 +1,24 @@
+{ lib, buildPythonPackage, fetchPypi, python3Packages }:
+buildPythonPackage rec {
+  pname = "js2py";
+  version = "0.71";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "Js2Py";
+    sha256 = "sha256-pBsQCd0UmK59Q2v6WslSoIypKku54x3Kbou5ZrSff84=";
+  };
+
+  propagatedBuildInputs = with python3Packages; [ six pyjsparser tzlocal ];
+
+  dontUseSetuptoolsCheck = true;
+
+  meta = with lib; {
+    homepage =
+      "JavaScript to Python Translator & JavaScript interpreter written in 100% pure Python";
+    description =
+      "JavaScript to Python Translator & JavaScript interpreter written in 100% pure Python";
+    license = licenses.mit;
+    maintainers = [ payas ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 50cd2e0a58dd..45f93150f0ad 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3742,6 +3742,8 @@ in {
     inherit (pkgs) jq;
   };
 
+  js2py = callPackage ../development/python-modules/js2py { };
+
   jsbeautifier = callPackage ../development/python-modules/jsbeautifier { };
 
   jsmin = callPackage ../development/python-modules/jsmin { };
