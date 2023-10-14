From: "haras" <social@hrvojej.anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/32] gfpgan
Date: Sat, 14 Oct 2023 00:13:39 +0000
Message-ID: <260968.patch.d2152b6d6cd0@nixpkgs.nixlore.dev>
In-Reply-To: <260968@nixpkgs.nixlore.dev>
References: <260968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260968/commits/d2152b6d6cd089ed12bf213af7bd39f1b33ba7c3
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gfpgan/default.nix         | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/gfpgan/default.nix

diff --git a/pkgs/development/python-modules/gfpgan/default.nix b/pkgs/development/python-modules/gfpgan/default.nix
new file mode 100644
index 000000000000..7e3b8538e27a
--- /dev/null
+++ b/pkgs/development/python-modules/gfpgan/default.nix
@@ -0,0 +1,51 @@
+{ basicsr
+, buildPythonPackage
+, cython
+, facexlib
+, fetchPypi
+, lmdb
+, numpy
+, opencv-python
+, pyyaml
+, scipy
+, torch
+, torchvision
+, tqdm
+, yapf
+, tensorboard
+}:
+
+buildPythonPackage rec {
+  pname = "gfpgan";
+  version = "1.3.8";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1yf4c25grfb97y1mrdanp6d3mwh4400nnlnb902279lfrq38nq91";
+  };
+
+  buildInputs = [ cython numpy ];
+  propagatedBuildInputs = [
+    basicsr
+    facexlib
+    lmdb
+    numpy
+    opencv-python
+    pyyaml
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
+    description =
+      "GFPGAN aims at developing Practical Algorithms for Real-world Face Restoration";
+    homepage = "https://github.com/TencentARC/GFPGAN";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3330140e3bc1..42b0b5f32fae 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4461,6 +4461,8 @@ self: super: with self; {
 
   gflags = callPackage ../development/python-modules/gflags { };
 
+  gfpgan = callPackage ../development/python-modules/gfpgan { };
+
   ghapi = callPackage ../development/python-modules/ghapi { };
 
   ghdiff = callPackage ../development/python-modules/ghdiff { };
