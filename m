From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] onnxruntime: remove oneDNN support and change maintainer
Date: Wed, 28 Sep 2022 13:11:33 +0000
Message-ID: <193332.patch.2710d0c4a3a5@nixpkgs.nixlore.dev>
In-Reply-To: <193332@nixpkgs.nixlore.dev>
References: <193332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193332/commits/2710d0c4a3a575d0bd5e78cb873f811fe4c103b1
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oneDNN version in 22.05 is too old I think.
---
 pkgs/development/libraries/onnxruntime/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
index 6431630daab1..3d22da2ee01b 100644
--- a/pkgs/development/libraries/onnxruntime/default.nix
+++ b/pkgs/development/libraries/onnxruntime/default.nix
@@ -13,7 +13,6 @@
 , howard-hinnant-date
 , nlohmann_json
 , boost
-, oneDNN
 , gtest
 , pythonSupport ? true
 , nsync
@@ -67,7 +66,6 @@ stdenv.mkDerivation rec {
     howard-hinnant-date
     nlohmann_json
     boost
-    oneDNN
   ] ++ lib.optionals pythonSupport ([
     flatbuffers
     nsync
@@ -91,7 +89,7 @@ stdenv.mkDerivation rec {
     "-Donnxruntime_USE_PREINSTALLED_EIGEN=ON"
     "-Donnxruntime_USE_MPI=ON"
     "-Deigen_SOURCE_PATH=${eigen.src}"
-    "-Donnxruntime_USE_DNNL=YES"
+    "-Donnxruntime_USE_DNNL=NO"
   ] ++ lib.optionals pythonSupport [
     "-Donnxruntime_ENABLE_PYTHON=ON"
   ];
@@ -133,6 +131,6 @@ stdenv.mkDerivation rec {
     # https://github.com/microsoft/onnxruntime/blob/master/BUILD.md#architectures
     platforms = platforms.unix;
     license = licenses.mit;
-    maintainers = with maintainers; [ jonringer puffnfresh ck3d ];
+    maintainers = with maintainers; [ fridh ];
   };
 }
