From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.safetensors: Use torchWithoutCuda for tests
Date: Tue, 15 Aug 2023 02:13:21 +0000
Message-ID: <249241.patch.8ad34d43fb2f@nixpkgs.nixlore.dev>
In-Reply-To: <249241@nixpkgs.nixlore.dev>
References: <249241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249241/commits/8ad34d43fb2f0615d3f5e7580f7d62f2403e80a6
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/safetensors/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/safetensors/default.nix b/pkgs/development/python-modules/safetensors/default.nix
index 06a2c3966a2d..aad92b91f8da 100644
--- a/pkgs/development/python-modules/safetensors/default.nix
+++ b/pkgs/development/python-modules/safetensors/default.nix
@@ -10,7 +10,7 @@
 , rustc
 , rustPlatform
 , setuptools-rust
-, torch
+, torchWithoutCuda
 , libiconv
 }:
 
@@ -46,7 +46,7 @@ buildPythonPackage rec {
   buildInputs = lib.optionals stdenv.isDarwin [ libiconv ];
 
   nativeCheckInputs = [
-    h5py numpy pytestCheckHook torch
+    h5py numpy pytestCheckHook torchWithoutCuda
   ];
   pytestFlagsArray = [ "tests" ];
   # don't require PaddlePaddle (not in Nixpkgs), Flax, or Tensorflow (onerous) to run tests:
