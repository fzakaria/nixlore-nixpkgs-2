From: "haras" <social@hrvojej.anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/32] controlnet-aux
Date: Sat, 14 Oct 2023 00:13:48 +0000
Message-ID: <260968.patch.e9606bdf238e@nixpkgs.nixlore.dev>
In-Reply-To: <260968@nixpkgs.nixlore.dev>
References: <260968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260968/commits/e9606bdf238e62a3c5b3ffe5e86f1a812d4eabc5
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/controlnet-aux/default.nix | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/controlnet-aux/default.nix

diff --git a/pkgs/development/python-modules/controlnet-aux/default.nix b/pkgs/development/python-modules/controlnet-aux/default.nix
new file mode 100644
index 000000000000..e729ad8f8329
--- /dev/null
+++ b/pkgs/development/python-modules/controlnet-aux/default.nix
@@ -0,0 +1,52 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, setuptools
+, wheel
+, filelock
+, huggingface-hub
+, opencv-python
+, torchvision
+, einops
+, scikit-image
+, timm
+, pythonRelaxDepsHook
+}:
+
+buildPythonPackage rec {
+  pname = "controlnet-aux";
+  version = "0.0.7";
+  format = "pyproject";
+
+  src = fetchPypi {
+    pname = "controlnet_aux";
+    inherit version;
+    hash = "sha256-23KZMjum04ni/mt9gTGgWica86SsKldHdUSMTQd4vow=";
+  };
+
+  propagatedBuildInputs = [
+    filelock
+    huggingface-hub
+    opencv-python
+    torchvision
+    einops
+    scikit-image
+    timm
+  ];
+
+  nativeBuildInputs = [
+    setuptools
+    wheel
+    pythonRelaxDepsHook
+  ];
+
+  pythonImportsCheck = [ "controlnet_aux" ];
+  pythonRemoveDeps = [ "opencv-python" ];
+
+  meta = with lib; {
+    description = "Auxillary models for controlnet";
+    homepage = "https://pypi.org/project/controlnet-aux/";
+    license = licenses.asl20;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ea2848967128..360887a9357e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1874,6 +1874,8 @@ self: super: with self; {
 
   connio = callPackage ../development/python-modules/connio { };
 
+  controlnet-aux = callPackage ../development/python-modules/controlnet-aux { };
+
   correctionlib = callPackage ../development/python-modules/correctionlib { };
 
   coqpit = callPackage ../development/python-modules/coqpit { };
