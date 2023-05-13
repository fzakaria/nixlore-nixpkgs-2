From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.torchaudio: 2.0.1 -> 2.0.2
Date: Sat, 13 May 2023 14:23:28 +0000
Message-ID: <231680.patch.1e9f4dfd0b38@nixpkgs.nixlore.dev>
In-Reply-To: <231680@nixpkgs.nixlore.dev>
References: <231680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231680/commits/1e9f4dfd0b389a4de6a652dd5ddc7779e4656c05
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/pytorch/audio/releases/tag/v2.0.2

* By default inherits "config.cudaSupport" configuration.
* Fixes build error for lack of cuda_cudart.
---
 pkgs/development/python-modules/torchaudio/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/torchaudio/default.nix b/pkgs/development/python-modules/torchaudio/default.nix
index 7bfd684b1e4a..62407481379e 100644
--- a/pkgs/development/python-modules/torchaudio/default.nix
+++ b/pkgs/development/python-modules/torchaudio/default.nix
@@ -1,24 +1,25 @@
 { lib
 , buildPythonPackage
+, config
 , fetchFromGitHub
 , cmake
 , pkg-config
 , ninja
 , pybind11
 , torch
-, cudaSupport ? false
+, cudaSupport ? config.cudaSupport or false
 , cudaPackages
 }:
 
 buildPythonPackage rec {
   pname = "torchaudio";
-  version = "2.0.1";
+  version = "2.0.2";
 
   src = fetchFromGitHub {
     owner = "pytorch";
     repo = "audio";
     rev = "v${version}";
-    hash = "sha256-qrDWFY+6eVV9prUzUzb5yzyFYtEvaSyEW0zeKqAg2Vk=";
+    hash = "sha256-9lB4gLXq0nXHT1+DNOlbJQqNndt2I6kVoNwhMO/2qlE=";
   };
 
   postPatch = ''
@@ -37,6 +38,7 @@ buildPythonPackage rec {
   buildInputs = [
     pybind11
   ] ++ lib.optionals cudaSupport [
+    cudaPackages.cuda_cudart
     cudaPackages.cudnn
   ];
   propagatedBuildInputs = [
