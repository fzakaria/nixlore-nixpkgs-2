From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.monai: init at 0.8.0
Date: Fri, 26 Nov 2021 21:52:36 +0000
Message-ID: <147538.patch.c991427e19a9@nixpkgs.nixlore.dev>
In-Reply-To: <147538@nixpkgs.nixlore.dev>
References: <147538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147538/commits/c991427e19a918f91b9e67f05e1bda667a0d14cb
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/monai/default.nix          | 65 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/development/python-modules/monai/default.nix

diff --git a/pkgs/development/python-modules/monai/default.nix b/pkgs/development/python-modules/monai/default.nix
new file mode 100644
index 000000000000..bfef2dfeabd6
--- /dev/null
+++ b/pkgs/development/python-modules/monai/default.nix
@@ -0,0 +1,65 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, ninja
+, ignite
+, numpy
+, pybind11
+, pytorch
+, which
+}:
+
+buildPythonPackage rec {
+  pname = "monai";
+  version = "0.8.0";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchFromGitHub {
+    owner = "Project-MONAI";
+    repo = pname;
+    rev = version;
+    sha256 = "08ji79ygrc90alak4q0nycm8wybkygyq22splagp6m256dmc1jhk";
+  };
+
+  # Ninja is not detected by setuptools here for some reason
+  patchPhase = ''
+    substituteInPlace "setup.cfg" --replace "ninja" ""
+  '';
+
+  preBuild = ''
+    export MAX_JOBS=$NIX_BUILD_CORES
+  '';
+
+  # note CUDA extensions will not be built if CUDA is not present
+  BUILD_MONAI = 1;
+
+  nativeBuildInputs = [ ninja which ];
+  buildInputs = [ pybind11 ];
+  propagatedBuildInputs = [ ignite numpy pytorch ];
+
+  doCheck = false;  # takes too long, numerous dependencies
+  pythonImportsCheck = [
+    "monai"
+    "monai.apps"
+    "monai.data"
+    "monai.engines"
+    "monai.handlers"
+    "monai.inferers"
+    "monai.losses"
+    "monai.metrics"
+    "monai.optimizers"
+    "monai.networks"
+    "monai.transforms"
+    "monai.utils"
+    "monai.visualize"
+  ];
+
+  meta = with lib; {
+    description = "Pytorch framework for deep learning in medical imaging";
+    homepage = "https://monai.io";
+    license = licenses.asl20;
+    maintainers = [ maintainers.bcdarwin ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7bf6e52459c7..36d12193c089 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4899,6 +4899,8 @@ in {
 
   mohawk = callPackage ../development/python-modules/mohawk { };
 
+  monai = callPackage ../development/python-modules/monai { };
+
   mongodict = callPackage ../development/python-modules/mongodict { };
 
   mongoengine = callPackage ../development/python-modules/mongoengine { };
