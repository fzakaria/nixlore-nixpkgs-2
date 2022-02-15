From: "Rehno Lindeque" <errantkid@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.torchtext: init at 0.11.2
Date: Tue, 15 Feb 2022 20:26:25 +0000
Message-ID: <160207.patch.c96132b4a0df@nixpkgs.nixlore.dev>
In-Reply-To: <160207@nixpkgs.nixlore.dev>
References: <160207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160207/commits/c96132b4a0df81106c91bddca6f895fe5d44469e
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torchtext/default.nix      | 65 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/development/python-modules/torchtext/default.nix

diff --git a/pkgs/development/python-modules/torchtext/default.nix b/pkgs/development/python-modules/torchtext/default.nix
new file mode 100644
index 000000000000..0834857e6f63
--- /dev/null
+++ b/pkgs/development/python-modules/torchtext/default.nix
@@ -0,0 +1,65 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+
+# Native build inputs
+, cmake
+, which
+
+# Build inputs
+, pybind11
+
+# Propogated build inputs
+, pytorch
+, requests
+, tqdm
+
+# Check inputs
+, pytestCheckHook
+}:
+
+
+buildPythonPackage rec {
+  version = "0.11.2";
+  pname = "torchtext";
+
+  # Pypi only contains platform specific wheels, fetching from github seems simpler
+  src = fetchFromGitHub {
+    owner = "pytorch";
+    repo = "text";
+    rev = "v${version}";
+    fetchSubmodules = true;
+    sha256 = "sha256:06x0m6s7zpqqwhngrv4gqsij924knhsgw820dnvjc5alpfdjcaqk";
+  };
+
+  dontUseCmakeConfigure = true;
+
+  nativeBuildInputs = [
+    cmake
+    which
+  ];
+
+  buildInputs =[
+    pybind11
+  ];
+
+  propagatedBuildInputs = [
+    pytorch
+    requests
+    tqdm
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "torchtext" ];
+
+  meta = {
+    homepage = https://pytorch.org;
+    description = "Data loaders and abstractions for text and NLP";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ ];
+    broken = true; # FIXME: tests can't find the torchtext._torchtext module generated via pybind11
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 989fcc901e5b..9ed100e8e27f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9915,6 +9915,8 @@ in {
 
   torchinfo = callPackage ../development/python-modules/torchinfo { };
 
+  torchtext = callPackage ../development/python-modules/torchtext { };
+
   torchvision = callPackage ../development/python-modules/torchvision { };
 
   torchvision-bin = callPackage ../development/python-modules/torchvision/bin.nix { };
