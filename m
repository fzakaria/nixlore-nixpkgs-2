From: "haras" <social@hrvojej.anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/32] facexlib
Date: Sat, 14 Oct 2023 00:13:35 +0000
Message-ID: <260968.patch.b454bcef7efd@nixpkgs.nixlore.dev>
In-Reply-To: <260968@nixpkgs.nixlore.dev>
References: <260968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260968/commits/b454bcef7efd85aab1aaf53538d6cf196b3d2c9b
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/facexlib/default.nix       | 46 +++++++++++++++++++
 .../python-modules/facexlib/root_dir.patch    | 41 +++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 89 insertions(+)
 create mode 100644 pkgs/development/python-modules/facexlib/default.nix
 create mode 100644 pkgs/development/python-modules/facexlib/root_dir.patch

diff --git a/pkgs/development/python-modules/facexlib/default.nix b/pkgs/development/python-modules/facexlib/default.nix
new file mode 100644
index 000000000000..fdfe4779c034
--- /dev/null
+++ b/pkgs/development/python-modules/facexlib/default.nix
@@ -0,0 +1,46 @@
+{ buildPythonPackage
+, cython
+, fetchPypi
+, filterpy
+, numba
+, numpy
+, opencv-python
+, pillow
+, scipy
+, torch
+, torchvision
+, tqdm
+}:
+
+buildPythonPackage rec {
+  pname = "facexlib";
+  version = "0.2.5";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1r378mb167k2hynrn1wsi78xbh2aw6x68i8f70nmcqsxxp20rqii";
+  };
+
+  patches = [ ./root_dir.patch ];
+  buildInputs = [ cython numpy ];
+  propagatedBuildInputs = [
+    filterpy
+    numba
+    numpy
+    numpy
+    opencv-python
+    pillow
+    scipy
+    torch
+    torchvision
+    tqdm
+  ];
+
+  # TODO FIXME
+  doCheck = false;
+
+  meta = {
+    description = "Basic face library";
+    homepage = "https://github.com/xinntao/facexlib";
+  };
+}
diff --git a/pkgs/development/python-modules/facexlib/root_dir.patch b/pkgs/development/python-modules/facexlib/root_dir.patch
new file mode 100644
index 000000000000..467514dd8152
--- /dev/null
+++ b/pkgs/development/python-modules/facexlib/root_dir.patch
@@ -0,0 +1,41 @@
+diff --git a/facexlib/detection/__init__.py b/facexlib/detection/__init__.py
+index f5d34ea..9e3b247 100644
+--- a/facexlib/detection/__init__.py
++++ b/facexlib/detection/__init__.py
+@@ -1,5 +1,6 @@
+ import torch
+ from copy import deepcopy
++import os
+ 
+ from facexlib.utils import load_file_from_url
+ from .retinaface import RetinaFace
+@@ -16,7 +17,7 @@ def init_detection_model(model_name, half=False, device='cuda', model_rootpath=N
+         raise NotImplementedError(f'{model_name} is not implemented.')
+ 
+     model_path = load_file_from_url(
+-        url=model_url, model_dir='facexlib/weights', progress=True, file_name=None, save_dir=model_rootpath)
++        url=model_url, model_dir=f'{os.getcwd()}/src/facexlib/weights', progress=True, file_name=None, save_dir=model_rootpath)
+ 
+     # TODO: clean pretrained model
+     load_net = torch.load(model_path, map_location=lambda storage, loc: storage)
+diff --git a/facexlib/parsing/__init__.py b/facexlib/parsing/__init__.py
+index 9be36a3..eb4da3f 100644
+--- a/facexlib/parsing/__init__.py
++++ b/facexlib/parsing/__init__.py
+@@ -3,6 +3,7 @@ import torch
+ from facexlib.utils import load_file_from_url
+ from .bisenet import BiSeNet
+ from .parsenet import ParseNet
++import os
+ 
+ 
+ def init_parsing_model(model_name='bisenet', half=False, device='cuda', model_rootpath=None):
+@@ -16,7 +17,7 @@ def init_parsing_model(model_name='bisenet', half=False, device='cuda', model_ro
+         raise NotImplementedError(f'{model_name} is not implemented.')
+ 
+     model_path = load_file_from_url(
+-        url=model_url, model_dir='facexlib/weights', progress=True, file_name=None, save_dir=model_rootpath)
++        url=model_url, model_dir=f'{os.getcwd()}/src/facexlib/weights', progress=True, file_name=None, save_dir=model_rootpath)
+     load_net = torch.load(model_path, map_location=lambda storage, loc: storage)
+     model.load_state_dict(load_net, strict=True)
+     model.eval()
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 59e33f09d5ab..3de1a26b9f38 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3784,6 +3784,8 @@ self: super: with self; {
 
   face-recognition-models = callPackage ../development/python-modules/face-recognition/models.nix { };
 
+  facexlib = callPackage ../development/python-modules/facexlib { };
+
   factory-boy = callPackage ../development/python-modules/factory-boy { };
 
   fairscale = callPackage ../development/python-modules/fairscale { };
