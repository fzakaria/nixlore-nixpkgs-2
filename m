From: "haras" <social@hrvojej.anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/32] torch-fidelity
Date: Sat, 14 Oct 2023 00:13:46 +0000
Message-ID: <260968.patch.17a5423441bb@nixpkgs.nixlore.dev>
In-Reply-To: <260968@nixpkgs.nixlore.dev>
References: <260968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260968/commits/17a5423441bb18531b8366305dcf7cc839096e57
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torch-fidelity/default.nix | 39 +++++++++++++++++++
 .../torch-fidelity/requirements.txt           |  6 +++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/torch-fidelity/default.nix
 create mode 100644 pkgs/development/python-modules/torch-fidelity/requirements.txt

diff --git a/pkgs/development/python-modules/torch-fidelity/default.nix b/pkgs/development/python-modules/torch-fidelity/default.nix
new file mode 100644
index 000000000000..d8e450222c17
--- /dev/null
+++ b/pkgs/development/python-modules/torch-fidelity/default.nix
@@ -0,0 +1,39 @@
+{ buildPythonPackage
+, fetchPypi
+, numpy
+, pillow
+, scipy
+, torch
+, torchvision
+, tqdm
+}:
+
+buildPythonPackage rec {
+  pname = "torch-fidelity";
+  version = "0.3.0";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "torch_fidelity";
+    sha256 = "0rib94c1qkhfcf0ag42xj1ydqjz7w4kwn91z9z65k5wik3dk6gix";
+  };
+
+  propagatedBuildInputs = [
+    numpy
+    pillow
+    scipy
+    torch
+    torchvision
+    tqdm
+  ];
+
+  postUnpack = ''
+    #source distribution of torch-fidelity doesn't include this file, while it's used by setup.py
+    cp ${./requirements.txt} torch_fidelity-${version}/requirements.txt
+  '';
+
+  # TODO FIXME
+  doCheck = false;
+
+  meta = { };
+}
diff --git a/pkgs/development/python-modules/torch-fidelity/requirements.txt b/pkgs/development/python-modules/torch-fidelity/requirements.txt
new file mode 100644
index 000000000000..3d1523eb4f77
--- /dev/null
+++ b/pkgs/development/python-modules/torch-fidelity/requirements.txt
@@ -0,0 +1,6 @@
+numpy
+Pillow
+scipy
+torch
+torchvision
+tqdm
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f85f7d449e56..7c9cabdada15 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14172,6 +14172,8 @@ self: super: with self; {
 
   torchaudio-bin = callPackage ../development/python-modules/torchaudio/bin.nix { };
 
+  torch-fidelity = callPackage ../development/python-modules/torch-fidelity { };
+
   torchdiffeq = callPackage ../development/python-modules/torchdiffeq { };
 
   torchgpipe = callPackage ../development/python-modules/torchgpipe { };
