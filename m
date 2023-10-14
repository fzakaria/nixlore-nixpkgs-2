From: "haras" <social@hrvojej.anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/32] basicsr
Date: Sat, 14 Oct 2023 00:13:29 +0000
Message-ID: <260968.patch.323fc7f73ea5@nixpkgs.nixlore.dev>
In-Reply-To: <260968@nixpkgs.nixlore.dev>
References: <260968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260968/commits/323fc7f73ea55923da285ec3a147ca2b13ca9169
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/basicsr/default.nix        | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/basicsr/default.nix

diff --git a/pkgs/development/python-modules/basicsr/default.nix b/pkgs/development/python-modules/basicsr/default.nix
new file mode 100644
index 000000000000..cb787d7285cc
--- /dev/null
+++ b/pkgs/development/python-modules/basicsr/default.nix
@@ -0,0 +1,56 @@
+{ addict
+, buildPythonPackage
+, cython
+, fetchPypi
+, future
+, lmdb
+, numpy
+, opencv-python
+, pillow
+, pyyaml
+, requests
+, scikit-image
+, scipy
+, torch
+, torchvision
+, tqdm
+, yapf
+, tensorboard
+}:
+
+buildPythonPackage rec {
+  pname = "basicsr";
+  version = "1.4.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "11qy60qqxdxp1k0w0xsmjr65bdnxh29xkd0kk7d4r5pghxd5k6xq";
+  };
+
+  buildInputs = [ cython numpy torch ];
+  propagatedBuildInputs = [
+    addict
+    future
+    lmdb
+    numpy
+    opencv-python
+    pillow
+    pyyaml
+    requests
+    scikit-image
+    scipy
+    torch
+    torchvision
+    tqdm
+    yapf
+    tensorboard
+  ];
+
+  # TODO FIXME
+  doCheck = false;
+
+  meta = {
+    description = "Open Source Image and Video Super-Resolution Toolbox";
+    homepage = "https://github.com/xinntao/BasicSR";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6397e6b00679..b4b09157fc2a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1329,6 +1329,8 @@ self: super: with self; {
 
   basiciw = callPackage ../development/python-modules/basiciw { };
 
+  basicsr = callPackage ../development/python-modules/basicsr { };
+
   batchgenerators = callPackage ../development/python-modules/batchgenerators { };
 
   batchspawner = callPackage ../development/python-modules/batchspawner { };
