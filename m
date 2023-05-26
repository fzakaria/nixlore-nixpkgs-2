From: "Moritz 'e1mo' Fromm" <git@e1mo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pbincli: Init at 0.3.5
Date: Fri, 26 May 2023 19:41:29 +0000
Message-ID: <234287.patch.987595f86be7@nixpkgs.nixlore.dev>
In-Reply-To: <234287@nixpkgs.nixlore.dev>
References: <234287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234287/commits/987595f86be7e9f0ecbdb88871843a9b347c2031
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/pbincli/default.nix | 45 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 ++
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/tools/misc/pbincli/default.nix

diff --git a/pkgs/tools/misc/pbincli/default.nix b/pkgs/tools/misc/pbincli/default.nix
new file mode 100644
index 000000000000..254bf033d71b
--- /dev/null
+++ b/pkgs/tools/misc/pbincli/default.nix
@@ -0,0 +1,45 @@
+{ lib
+, fetchPypi
+, python3
+, runCommand
+, pbincli
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "PBinCLI";
+  version = "0.3.5";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-z9l4/4GV9/WGoTCVvCy7xD02n9dIjZUbMr/2t8xwa+Q=";
+  };
+
+  propagatedBuildInputs = with python3.pkgs; [
+    pycryptodome
+    sjcl
+    base58
+    requests
+  ];
+
+  pythonImportsCheck = [ "pbincli" ];
+
+  passthru.tests = {
+    binaryWorks = runCommand "${pname}-binary-test" {} ''
+      export PATH=${pbincli}/bin:$PATH
+      pbincli send --help | grep "Send data to PrivateBin instance"
+      pbincli get --help | grep "Get data from PrivateBin instance"
+      pbincli delete --help | grep "Delete paste from PrivateBin instance"
+
+      touch $out
+    '';
+  };
+
+  meta = with lib; {
+    description = "Command line client for PrivateBin";
+    homepage = "https://github.com/r4sas/PBinCLI/";
+    changelog = "https://github.com/r4sas/PBinCLI/releases/tag/${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ e1mo ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9e332ce77927..600ac8e050b2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34290,6 +34290,8 @@ with pkgs;
 
   pb_cli = callPackage ../tools/misc/pb_cli { };
 
+  pbincli = callPackage ../tools/misc/pbincli { };
+
   capture = callPackage ../tools/misc/capture { };
 
   pbrt = callPackage ../applications/graphics/pbrt { };
