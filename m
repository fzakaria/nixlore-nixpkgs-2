From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] python310Packages.clean-fid: init at 0.1.35
Date: Tue, 16 May 2023 13:50:28 +0000
Message-ID: <232238.patch.a1a072ee66f8@nixpkgs.nixlore.dev>
In-Reply-To: <232238@nixpkgs.nixlore.dev>
References: <232238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232238/commits/a1a072ee66f82eba4949688d5afd41b9c64f4ba4
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/clean-fid/default.nix      | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/clean-fid/default.nix

diff --git a/pkgs/development/python-modules/clean-fid/default.nix b/pkgs/development/python-modules/clean-fid/default.nix
new file mode 100644
index 000000000000..7a2f328185e4
--- /dev/null
+++ b/pkgs/development/python-modules/clean-fid/default.nix
@@ -0,0 +1,50 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+
+# dependencies
+, numpy
+, pillow
+, requests
+, scipy
+, torch
+, torchvision
+, tqdm
+}:
+
+buildPythonPackage rec {
+  pname = "clean-fid";
+  version = "0.1.35";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "GaParmar";
+    repo = "clean-fid";
+    rev = "c8ffa420a3923e8fd87c1e75170de2cf59d2644b";
+    hash = "sha256-fqBU/TmCXDTPU3KTP0+VYQoP+HsT2UMcZeLzQHKD9hw=";
+  };
+
+  propagatedBuildInputs = [
+    numpy
+    pillow
+    requests
+    scipy
+    torch
+    torchvision
+    tqdm
+  ];
+
+  pythonImportsCheck = [
+    "cleanfid"
+  ];
+
+  # no tests1
+  doCheck = false;
+
+  meta = with lib; {
+    description = "PyTorch - FID calculation with proper image resizing and quantization steps [CVPR 2022]";
+    homepage = "https://github.com/GaParmar/clean-fid";
+    license = licenses.mit;
+    maintainers = teams.tts.members;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 06f8e307c77e..fc37a0252fb2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1833,6 +1833,8 @@ self: super: with self; {
 
   cle = callPackage ../development/python-modules/cle { };
 
+  clean-fid = callPackage ../development/python-modules/clean-fid { };
+
   cleo = callPackage ../development/python-modules/cleo { };
 
   clevercsv = callPackage ../development/python-modules/clevercsv { };
