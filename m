From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] pythondata-software-compiler_rt: init at 2023.04
Date: Wed, 14 Jun 2023 00:32:57 +0000
Message-ID: <237658.patch.eac4085915ec@nixpkgs.nixlore.dev>
In-Reply-To: <237658@nixpkgs.nixlore.dev>
References: <237658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237658/commits/eac4085915ecd11c9fbc99ae1e7d0f30f00bdd11
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/pythondata-software-compiler_rt/default.nix

diff --git a/pkgs/development/python-modules/pythondata-software-compiler_rt/default.nix b/pkgs/development/python-modules/pythondata-software-compiler_rt/default.nix
new file mode 100644
index 000000000000..bd4f5fd03bab
--- /dev/null
+++ b/pkgs/development/python-modules/pythondata-software-compiler_rt/default.nix
@@ -0,0 +1,28 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+}:
+
+buildPythonPackage rec {
+  pname = "pythondata-software-compiler-rt";
+  version = "2020.04";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "litex-hub";
+    repo = "pythondata-software-compiler_rt";
+    rev = version;
+    hash = "sha256-nE0ZvdlHj4BfbKd1D+AqCHGpVXNMovOIGKMT32WqZ3A=";
+  };
+
+  pythonImportsCheck = [ "pythondata_software_compiler_rt" ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Python module containing data files for compiler_rt software (for use with LiteX";
+    homepage = "https://github.com/litex-hub/pythondata-software-compiler_rt";
+    license = with licenses; [ ];
+    maintainers = with maintainers; [ raitobezarius ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c8bfeb59cf5c..655940ef9d56 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6242,6 +6242,7 @@ self: super: with self; {
   litex-boards = callPackage ../development/python-modules/litex-boards { };
 
   pythondata-software-picolibc = callPackage ../development/python-modules/pythondata-software-picolibc { };
+  pythondata-software-compiler_rt = callPackage ../development/python-modules/pythondata-software-compiler_rt { };
   mike = callPackage ../development/python-modules/mike { };
 
   milc = callPackage ../development/python-modules/milc { };
