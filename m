From: "ishiy" <y.ishihara.1993@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.chainer: 6.5.0 -> 7.7.0
Date: Thu, 28 Jan 2021 15:29:54 +0000
Message-ID: <111021.patch.8798f2c09aab@nixpkgs.nixlore.dev>
In-Reply-To: <111021@nixpkgs.nixlore.dev>
References: <111021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111021/commits/8798f2c09aaba37d178767e58163d00c4d36707f
X-GitHub-Login: ishiy1993
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/chainer/default.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/chainer/default.nix b/pkgs/development/python-modules/chainer/default.nix
index 0c3b7a946fcd..ef218b615b9e 100644
--- a/pkgs/development/python-modules/chainer/default.nix
+++ b/pkgs/development/python-modules/chainer/default.nix
@@ -5,7 +5,7 @@
 
 buildPythonPackage rec {
   pname = "chainer";
-  version = "6.5.0";
+  version = "7.7.0";
   disabled = !isPy3k; # python2.7 abandoned upstream
 
   # no tests in Pypi tarball
@@ -13,14 +13,9 @@ buildPythonPackage rec {
     owner = "chainer";
     repo = "chainer";
     rev = "v${version}";
-    sha256 = "0ha9fbl6sa3fbnsz3y1pg335iiskdbxw838m5j06zgzy156zna1x";
+    sha256 = "0m97k5bv4pcp5rvbczvrr2vxddwzw2h42cm021f5y779jx5ghclh";
   };
 
-  # remove on 7.0 or 6.6 release
-  postPatch = ''
-    sed -i '/typing/d' setup.py
-  '';
-
   checkInputs = [
     pytest
     mock
@@ -35,7 +30,7 @@ buildPythonPackage rec {
 
   # avoid gpu tests
   checkPhase = ''
-    pytest tests/chainer_tests/utils_tests -k 'not gpu and not cupy'
+    pytest tests/chainer_tests/utils_tests -k 'not gpu and not cupy and not ideep'
   '';
 
   meta = with lib; {
