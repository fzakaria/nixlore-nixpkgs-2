From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] pythondata-cpu-vexriscv: init at 2020.04
Date: Wed, 14 Jun 2023 00:32:59 +0000
Message-ID: <237658.patch.233507f3c437@nixpkgs.nixlore.dev>
In-Reply-To: <237658@nixpkgs.nixlore.dev>
References: <237658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237658/commits/233507f3c4373f676fb86e5a5184d0a483e2e470
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pythondata-cpu-vexriscv/default.nix       | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/pythondata-cpu-vexriscv/default.nix

diff --git a/pkgs/development/python-modules/pythondata-cpu-vexriscv/default.nix b/pkgs/development/python-modules/pythondata-cpu-vexriscv/default.nix
new file mode 100644
index 000000000000..e234dab36332
--- /dev/null
+++ b/pkgs/development/python-modules/pythondata-cpu-vexriscv/default.nix
@@ -0,0 +1,30 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+}:
+
+buildPythonPackage rec {
+  pname = "pythondata-cpu-vexriscv";
+  version = "2020.04";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "litex-hub";
+    repo = "pythondata-cpu-vexriscv";
+    rev = version;
+    hash = "sha256-6+cLGXhj16rlMRZ3p+qJ4FvIrRtvYUn+DKzqNT522NE=";
+    fetchSubmodules = true;
+  };
+
+  pythonImportsCheck = [ "pythondata_cpu_vexriscv" ];
+
+  # This is data.
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Python module containing verilog files for vexriscv cpu (for use with LiteX";
+    homepage = "https://github.com/litex-hub/pythondata-cpu-vexriscv.git";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ raitobezarius ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4bef0ba7bd50..52003f4f5831 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6243,8 +6243,10 @@ self: super: with self; {
 
   litespi = callPackage ../development/python-modules/litespi { };
 
+  pythondata-cpu-vexriscv = callPackage ../development/python-modules/pythondata-cpu-vexriscv { };
   pythondata-software-picolibc = callPackage ../development/python-modules/pythondata-software-picolibc { };
   pythondata-software-compiler_rt = callPackage ../development/python-modules/pythondata-software-compiler_rt { };
+
   mike = callPackage ../development/python-modules/mike { };
 
   milc = callPackage ../development/python-modules/milc { };
