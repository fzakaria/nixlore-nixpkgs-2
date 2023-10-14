From: "haras" <social@hrvojej.anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/32] clipseg
Date: Sat, 14 Oct 2023 00:13:31 +0000
Message-ID: <260968.patch.1321bc6f461d@nixpkgs.nixlore.dev>
In-Reply-To: <260968@nixpkgs.nixlore.dev>
References: <260968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260968/commits/1321bc6f461de1dcaed0ba99c04adfe4283353d5
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/clipseg/default.nix        | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/clipseg/default.nix

diff --git a/pkgs/development/python-modules/clipseg/default.nix b/pkgs/development/python-modules/clipseg/default.nix
new file mode 100644
index 000000000000..c0cc34725f0f
--- /dev/null
+++ b/pkgs/development/python-modules/clipseg/default.nix
@@ -0,0 +1,34 @@
+{ buildPythonPackage
+, clip-anytorch
+, fetchFromGitHub
+, matplotlib
+, numpy
+, opencv-python
+, scipy
+, torch
+, torchvision
+}:
+
+buildPythonPackage {
+  pname = "clipseg";
+  version = "0.0.1";
+
+  src = fetchFromGitHub {
+    owner = "invoke-ai";
+    repo = "clipseg";
+    rev = "master";
+    sha256 = "sha256-S5RAeodqG7X6E5hnFhorR3LmfapKD9r50PqXGuc5sXE=";
+  };
+
+  propagatedBuildInputs =
+    [ numpy scipy matplotlib torch torchvision opencv-python clip-anytorch ];
+
+  # TODO FIXME
+  doCheck = false;
+
+  meta = {
+    description = ''
+      This repository contains the code used in the paper "Image Segmentation Using Text and Image Prompts".'';
+    homepage = "https://github.com/timojl/clipseg";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cd234d09f48c..69d401bd86b3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2058,6 +2058,8 @@ self: super: with self; {
 
   clip-anytorch = callPackage ../development/python-modules/clip-anytorch { };
 
+  clipseg = callPackage ../development/python-modules/clipseg { };
+
   clr-loader = callPackage ../development/python-modules/clr-loader { };
 
   cock = callPackage ../development/python-modules/cock { };
