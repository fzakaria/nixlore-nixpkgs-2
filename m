From: =?utf-8?q?Elizabeth_Pa=C5=BA?= <me@ehllie.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] unrestrict dependencies
Date: Mon, 10 Oct 2022 19:43:35 +0000
Message-ID: <195402.patch.4831791ce38d@nixpkgs.nixlore.dev>
In-Reply-To: <195402@nixpkgs.nixlore.dev>
References: <195402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195402/commits/4831791ce38d31507db7741197cab547edf813fd
X-GitHub-Login: ehllie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/onnx/default.nix     | 2 ++
 pkgs/development/python-modules/skl2onnx/default.nix | 7 +++++++
 2 files changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/onnx/default.nix b/pkgs/development/python-modules/onnx/default.nix
index d5db23bc2b0b..97ec90233b07 100644
--- a/pkgs/development/python-modules/onnx/default.nix
+++ b/pkgs/development/python-modules/onnx/default.nix
@@ -47,6 +47,8 @@ buildPythonPackage rec {
     patchShebangs tools/protoc-gen-mypy.py
     substituteInPlace tools/protoc-gen-mypy.sh.in \
       --replace "/bin/bash" "${bash}/bin/bash"
+    substituteInPlace requirements.txt \
+      --replace "protobuf >= 3.12.2, <= 3.20.1" "protobuf"
 
     sed -i '/pytest-runner/d' setup.py
   '';
diff --git a/pkgs/development/python-modules/skl2onnx/default.nix b/pkgs/development/python-modules/skl2onnx/default.nix
index 4e8f95863119..f84e45e70ef7 100644
--- a/pkgs/development/python-modules/skl2onnx/default.nix
+++ b/pkgs/development/python-modules/skl2onnx/default.nix
@@ -21,6 +21,13 @@ buildPythonPackage rec {
     hash = "sha256-XzUva5uFX/rGMFpwfwLH1Db0Nok47pBJCSqVo1ZcJz0=";
   };
 
+  postPatch = ''
+    substituteInPlace requirements.txt \
+      --replace "scikit-learn>=0.19" ""
+    substituteInPlace requirements.txt \
+      --replace "scikit-learn<=1.1.1" "scikit-learn"
+  '';
+
   propagatedBuildInputs = [
     numpy
     scipy
