From: "Marcos Conceicao" <marcosrdac@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] warp-lang: init at 0.2.0
Date: Fri, 06 May 2022 22:31:49 +0000
Message-ID: <171873.patch.a3e707f7be61@nixpkgs.nixlore.dev>
In-Reply-To: <171873@nixpkgs.nixlore.dev>
References: <171873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171873/commits/a3e707f7be61fea31a3bf8f77c2aa7ef7a00db0c
X-GitHub-Login: marcosrdac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/warp-lang/default.nix      | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/warp-lang/default.nix

diff --git a/pkgs/development/python-modules/warp-lang/default.nix b/pkgs/development/python-modules/warp-lang/default.nix
new file mode 100644
index 000000000000..e09811e4940e
--- /dev/null
+++ b/pkgs/development/python-modules/warp-lang/default.nix
@@ -0,0 +1,29 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, numpy
+, cudatoolkit
+}:
+
+buildPythonPackage rec {
+  pname = "warp-lang";
+  version = "0.2.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-htcUS/qPqL2eyT7c+rnE/SQPR7mAVwf/F2OlDtJVMs8=";
+  };
+
+  propagatedBuildInputs = [ cudatoolkit numpy ];
+  pythonImportsCheck = [ "warp" ];
+
+  # Needs CUDA device at runtime to run the tests
+  doCheck = false;
+
+  meta = with lib; {
+    description = "A Python framework for high performance GPU simulation and graphics";
+    homepage = "https://github.com/NVIDIA/warp";
+    maintainers = with maintainers; [ marcosrdac ];
+    license = licenses.nvidia-warp;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 50ed104cbe80..471309d7d48c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10840,6 +10840,8 @@ in {
 
   warlock = callPackage ../development/python-modules/warlock { };
 
+  warp-lang = callPackage ../development/python-modules/warp-lang { };
+
   warrant = callPackage ../development/python-modules/warrant { };
 
   warrant-lite = callPackage ../development/python-modules/warrant-lite { };
