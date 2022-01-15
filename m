From: "Vikram Narayanan" <vikram186@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] slicer: fix build
Date: Sat, 15 Jan 2022 09:07:19 +0000
Message-ID: <155086.patch.83036951ea6a@nixpkgs.nixlore.dev>
In-Reply-To: <155086@nixpkgs.nixlore.dev>
References: <155086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155086/commits/83036951ea6a88904e13dfc523751dae49d605ca
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 182c8be43317221676de695fa76dd680e4bc7ee9)
---
 pkgs/development/python-modules/slicer/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/slicer/default.nix b/pkgs/development/python-modules/slicer/default.nix
index f8329dbab479..89fb4e5dc728 100644
--- a/pkgs/development/python-modules/slicer/default.nix
+++ b/pkgs/development/python-modules/slicer/default.nix
@@ -5,6 +5,7 @@
 , pytestCheckHook
 , pandas
 , pytorch
+, scipy
 }:
 
 buildPythonPackage rec {
@@ -17,7 +18,7 @@ buildPythonPackage rec {
     sha256 = "f5d5f7b45f98d155b9c0ba6554fa9770c6b26d5793a3e77a1030fb56910ebeec";
   };
 
-  checkInputs = [ pytestCheckHook pandas pytorch ];
+  checkInputs = [ pytestCheckHook pandas pytorch scipy ];
 
   meta = with lib; {
     description = "Wraps tensor-like objects and provides a uniform slicing interface via __getitem__";
