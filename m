From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] torchvision: update reason why tests fails
Date: Tue, 29 Dec 2020 23:07:35 +0000
Message-ID: <107925.patch.d198cbabe7c6@nixpkgs.nixlore.dev>
In-Reply-To: <107925@nixpkgs.nixlore.dev>
References: <107925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107925/commits/d198cbabe7c6c78a1b161ee139e1debd6e5d6e92
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torchvision/default.nix         | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/torchvision/default.nix b/pkgs/development/python-modules/torchvision/default.nix
index 12af086a07db..ea702a78fe1d 100644
--- a/pkgs/development/python-modules/torchvision/default.nix
+++ b/pkgs/development/python-modules/torchvision/default.nix
@@ -9,7 +9,7 @@
 , scipy
 , pillow
 , pytorch
-, pytestCheckHook
+, pytest
 }:
 
 buildPythonPackage rec {
@@ -25,19 +25,21 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [ libpng ninja which ];
 
-  TORCHVISION_INCLUDE="${libjpeg_turbo.dev}/include/";
-  TORCHVISION_LIBRARY="${libjpeg_turbo}/lib/";
+  TORCHVISION_INCLUDE = "${libjpeg_turbo.dev}/include/";
+  TORCHVISION_LIBRARY = "${libjpeg_turbo}/lib/";
 
   buildInputs = [ libjpeg_turbo libpng ];
 
   propagatedBuildInputs = [ numpy pillow pytorch scipy ];
 
-  # checks fail to import _C.so and various other failures
+  # tries to download many datasets for tests
   doCheck = false;
 
-  checkInputs = [ pytestCheckHook ];
+  checkPhase = ''
+    HOME=$TMPDIR py.test test --ignore=test/test_datasets_download.py
+  '';
 
-  pytestFlagsArray = [ "--ignore=test/test_datasets_download.py" ];
+  checkInputs = [ pytest ];
 
   meta = with stdenv.lib; {
     description = "PyTorch vision library";
