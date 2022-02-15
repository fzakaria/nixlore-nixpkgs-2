From: "Rehno Lindeque" <errantkid@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.sacrebleu: init at 1.5.1
Date: Tue, 15 Feb 2022 20:14:11 +0000
Message-ID: <160205.patch.64ab7ab9debb@nixpkgs.nixlore.dev>
In-Reply-To: <160205@nixpkgs.nixlore.dev>
References: <160205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160205/commits/64ab7ab9debb6d93311083a735419f837d8d6022
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sacrebleu/default.nix      | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/sacrebleu/default.nix

diff --git a/pkgs/development/python-modules/sacrebleu/default.nix b/pkgs/development/python-modules/sacrebleu/default.nix
new file mode 100644
index 000000000000..81ffdb9193a5
--- /dev/null
+++ b/pkgs/development/python-modules/sacrebleu/default.nix
@@ -0,0 +1,56 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+
+# Propagated build inputs
+, portalocker
+, regex
+, tabulate
+, numpy
+, colorama
+
+# Check inputs
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "sacrebleu";
+  version = "1.5.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256:0jxq311kkszpqm58bl043rcczdxjfqwwxyw313pxfpf45q6ly678";
+  };
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace "portalocker==" "portalocker>="
+  '';
+
+  propagatedBuildInputs = [
+    portalocker
+    regex
+    tabulate
+    numpy
+    colorama
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+  ];
+
+  disabledTestPaths = [
+    # all api tests require network access
+    "test/test_api.py"
+  ];
+
+  pythonImportsCheck = [ "sacrebleu" ];
+
+  meta = with lib; {
+    description = "Hassle-free computation of shareable, comparable, and reproducible BLEU, chrF, and TER scores";
+    homepage = "https://github.com/mjpost/sacrebleu";
+    changelog = "https://github.com/mjpost/sacrebleu/blob/v{version}/CHANGELOG.md";
+    license = licenses.asl20;
+    maintainers = with maintainers; [  ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 989fcc901e5b..03e8b5d183c0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8813,6 +8813,8 @@ in {
 
   sacremoses = callPackage ../development/python-modules/sacremoses { };
 
+  sacrebleu = callPackage ../development/python-modules/sacrebleu { };
+
   safe = callPackage ../development/python-modules/safe { };
 
   safety = callPackage ../development/python-modules/safety { };
