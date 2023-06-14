From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] pythondata-software-picolibc: init at 2023.04
Date: Wed, 14 Jun 2023 00:32:56 +0000
Message-ID: <237658.patch.ae40cd23c29f@nixpkgs.nixlore.dev>
In-Reply-To: <237658@nixpkgs.nixlore.dev>
References: <237658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237658/commits/ae40cd23c29fcc1dd5708560b1d095fdff844bb0
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pythondata-software-picolibc/default.nix  | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/pythondata-software-picolibc/default.nix

diff --git a/pkgs/development/python-modules/pythondata-software-picolibc/default.nix b/pkgs/development/python-modules/pythondata-software-picolibc/default.nix
new file mode 100644
index 000000000000..6fd018f41ddf
--- /dev/null
+++ b/pkgs/development/python-modules/pythondata-software-picolibc/default.nix
@@ -0,0 +1,29 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+}:
+
+buildPythonPackage rec {
+  pname = "pythondata-software-picolibc";
+  version = "2023.04";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "litex-hub";
+    repo = "pythondata-software-picolibc";
+    rev = version;
+    hash = "sha256-0OpEdBGu/tkFFPUi1RLsTqF2tKwLSfYIi+vPqgfLMd8=";
+    fetchSubmodules = true;
+  };
+
+  pythonImportsCheck = [ "pythondata_software_picolibc" ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Python module containing data files for picolibc software (for use with LiteX";
+    homepage = "https://github.com/litex-hub/pythondata-software-picolibc";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ raitobezarius ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 94a78cce6890..c8bfeb59cf5c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6241,6 +6241,7 @@ self: super: with self; {
 
   litex-boards = callPackage ../development/python-modules/litex-boards { };
 
+  pythondata-software-picolibc = callPackage ../development/python-modules/pythondata-software-picolibc { };
   mike = callPackage ../development/python-modules/mike { };
 
   milc = callPackage ../development/python-modules/milc { };
