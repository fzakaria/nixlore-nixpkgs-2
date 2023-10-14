From: "haras" <social@hrvojej.anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/32] codeformer
Date: Sat, 14 Oct 2023 00:13:32 +0000
Message-ID: <260968.patch.8f574fbb041c@nixpkgs.nixlore.dev>
In-Reply-To: <260968@nixpkgs.nixlore.dev>
References: <260968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260968/commits/8f574fbb041c9b6eca0de898aab2a711193025a4
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/codeformer/default.nix     | 131 ++++++++++++++++++
 .../python-modules/codeformer/root_dir.patch  |  13 ++
 pkgs/top-level/python-packages.nix            |   2 +
 3 files changed, 146 insertions(+)
 create mode 100644 pkgs/development/python-modules/codeformer/default.nix
 create mode 100644 pkgs/development/python-modules/codeformer/root_dir.patch

diff --git a/pkgs/development/python-modules/codeformer/default.nix b/pkgs/development/python-modules/codeformer/default.nix
new file mode 100644
index 000000000000..1b2f7a631948
--- /dev/null
+++ b/pkgs/development/python-modules/codeformer/default.nix
@@ -0,0 +1,131 @@
+{ addict
+  # TODO: FIXME
+  # , basicsr
+, stdenv
+, future
+, gdown
+, lmdb
+, lpips
+, numpy
+, opencv-python
+, pillow
+, pyyaml
+, requests
+, scikit-image
+, scipy
+, fetchFromGitHub
+, buildPythonPackage
+, torch
+, cython
+, torchvision
+, tqdm
+, wget
+, yapf
+}:
+
+let
+  nestedBasicsr = buildPythonPackage
+    {
+      pname = "basicsr";
+      version = "0.1.2";
+
+      src = fetchFromGitHub {
+        owner = "sczhou";
+        repo = "CodeFormer";
+        rev = "c5b4593074ba6214284d6acd5f1719b6c5d739af";
+        sha256 = "sha256-JyyJe+VBeNK5rRaPJ4jYdKZqLnRfayHWkTwFNrSfseY=";
+      };
+
+      preBuild = ''
+        ln -s basicsr/setup.py setup.py
+      '';
+
+      postPatch = ''
+        substituteInPlace requirements.txt \
+          --replace opencv-python "" \
+          --replace tb-nightly ""
+      '';
+
+
+      nativeBuildInputs = [ cython ];
+
+      propagatedBuildInputs = [
+        pillow
+        pyyaml
+        addict
+        future
+        gdown
+        lmdb
+        lpips
+        numpy
+        opencv-python
+        requests
+        scikit-image
+        scipy
+        torch
+        torchvision
+        tqdm
+        wget
+        yapf
+      ];
+
+      doCheck = false;
+
+      meta = {
+        description =
+          "Towards Robust Blind Face Restoration with Codebook Lookup Transformer (NeurIPS 2022)";
+        homepage = "None";
+      };
+    };
+in
+stdenv.mkDerivation {
+  pname = "codeformer";
+  version = "0.1.2";
+
+  src = fetchFromGitHub {
+    owner = "sczhou";
+    repo = "CodeFormer";
+    rev = "c5b4593074ba6214284d6acd5f1719b6c5d739af";
+    sha256 = "sha256-JyyJe+VBeNK5rRaPJ4jYdKZqLnRfayHWkTwFNrSfseY=";
+  };
+
+  buildPhase = ''
+    mkdir -p $out/lib/python3.10/site-packages
+    cp -R ./ $out/lib/python3.10/site-packages/codeformer/
+    cd $out/lib/python3.10/site-packages/codeformer/
+    cp -R ${nestedBasicsr}/lib/python3.10/site-packages/basicsr ./basicsr/
+  '';
+
+  dontInstall = true;
+
+  patches = [ ./root_dir.patch ];
+
+  propagatedBuildInputs = [
+    pillow
+    pyyaml
+    addict
+    future
+    gdown
+    lmdb
+    lpips
+    numpy
+    opencv-python
+    requests
+    scikit-image
+    scipy
+    torch
+    torchvision
+    tqdm
+    wget
+    yapf
+  ];
+
+  # TODO FIXME
+  doCheck = false;
+
+  meta = {
+    description =
+      "Towards Robust Blind Face Restoration with Codebook Lookup Transformer (NeurIPS 2022)";
+    homepage = "None";
+  };
+}
diff --git a/pkgs/development/python-modules/codeformer/root_dir.patch b/pkgs/development/python-modules/codeformer/root_dir.patch
new file mode 100644
index 000000000000..e524223a6479
--- /dev/null
+++ b/pkgs/development/python-modules/codeformer/root_dir.patch
@@ -0,0 +1,13 @@
+diff --git a/facelib/utils/misc.py b/facelib/utils/misc.py
+index 0240187..0570161 100644
+--- a/facelib/utils/misc.py
++++ b/facelib/utils/misc.py
+@@ -10,7 +10,7 @@ from urllib.parse import urlparse
+ import gdown
+ 
+ 
+-ROOT_DIR = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
++ROOT_DIR = f'{os.getcwd()}/models/facelib'
+ 
+ 
+ def download_pretrained_models(file_ids, save_path_root):
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 69d401bd86b3..0b75c47bc275 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2198,6 +2198,8 @@ self: super: with self; {
 
   codecov = callPackage ../development/python-modules/codecov { };
 
+  codeformer = callPackage ../development/python-modules/codeformer { };
+
   codepy = callPackage ../development/python-modules/codepy { };
 
   cogapp = callPackage ../development/python-modules/cogapp { };
