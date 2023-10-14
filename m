From: "haras" <social@hrvojej.anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/32] realesrgan
Date: Sat, 14 Oct 2023 00:13:44 +0000
Message-ID: <260968.patch.010351fd22ea@nixpkgs.nixlore.dev>
In-Reply-To: <260968@nixpkgs.nixlore.dev>
References: <260968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260968/commits/010351fd22ea7ac728cde33087b77b3200329cc0
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/realesrgan/default.nix     | 47 +++++++++++++++++++
 .../python-modules/realesrgan/root_dir.patch  | 13 +++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/realesrgan/default.nix
 create mode 100644 pkgs/development/python-modules/realesrgan/root_dir.patch

diff --git a/pkgs/development/python-modules/realesrgan/default.nix b/pkgs/development/python-modules/realesrgan/default.nix
new file mode 100644
index 000000000000..2dca5e869f69
--- /dev/null
+++ b/pkgs/development/python-modules/realesrgan/default.nix
@@ -0,0 +1,47 @@
+{ basicsr
+, buildPythonPackage
+, cython
+, facexlib
+, fetchPypi
+, gfpgan
+, numpy
+, opencv-python
+, pillow
+, torch
+, torchvision
+, tqdm
+}:
+
+buildPythonPackage rec {
+  pname = "realesrgan";
+  version = "0.3.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0zpcri2pf33jmy64zvl2rj08zc6zrh1gb4bfc1qp0i4zmfbdldhd";
+  };
+
+  patches = [ ./root_dir.patch ];
+
+  buildInputs = [ cython numpy ];
+  propagatedBuildInputs = [
+    basicsr
+    facexlib
+    gfpgan
+    numpy
+    opencv-python
+    pillow
+    torch
+    torchvision
+    tqdm
+  ];
+
+  # TODO FIXME
+  doCheck = false;
+
+  meta = {
+    description =
+      "Real-ESRGAN aims at developing Practical Algorithms for General Image Restoration";
+    homepage = "https://github.com/xinntao/Real-ESRGAN";
+  };
+}
diff --git a/pkgs/development/python-modules/realesrgan/root_dir.patch b/pkgs/development/python-modules/realesrgan/root_dir.patch
new file mode 100644
index 000000000000..4fbab43ec061
--- /dev/null
+++ b/pkgs/development/python-modules/realesrgan/root_dir.patch
@@ -0,0 +1,13 @@
+diff --git a/realesrgan/utils.py b/realesrgan/utils.py
+index 67e5232..3d36793 100644
+--- a/realesrgan/utils.py
++++ b/realesrgan/utils.py
+@@ -8,7 +8,7 @@ import torch
+ from basicsr.utils.download_util import load_file_from_url
+ from torch.nn import functional as F
+ 
+-ROOT_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
++ROOT_DIR = f'{os.getcwd()}/src/realesrgan'
+ 
+ 
+ class RealESRGANer():
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f47699626e98..d53585523f83 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12162,6 +12162,8 @@ self: super: with self; {
 
   reactivex = callPackage ../development/python-modules/reactivex { };
 
+  realesrgan = callPackage ../development/python-modules/realesrgan { };
+
   rebulk = callPackage ../development/python-modules/rebulk { };
 
   recipe-scrapers = callPackage ../development/python-modules/recipe-scrapers { };
