From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] python3Packages.numpy: remove unneeded patch
Date: Tue, 23 Nov 2021 05:38:22 +0000
Message-ID: <147092.patch.dfcd49afe25d@nixpkgs.nixlore.dev>
In-Reply-To: <147092@nixpkgs.nixlore.dev>
References: <147092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147092/commits/dfcd49afe25d931432844f057cdc541c0ebe1018
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch was already merged upstream, no longer relevant
---
 pkgs/development/python-modules/numpy/default.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/numpy/default.nix b/pkgs/development/python-modules/numpy/default.nix
index ce75f42c20ca..fef5dfb163bd 100644
--- a/pkgs/development/python-modules/numpy/default.nix
+++ b/pkgs/development/python-modules/numpy/default.nix
@@ -50,13 +50,7 @@ in buildPythonPackage rec {
     sha256 = "423216d8afc5923b15df86037c6053bf030d15cc9e3224206ef868c2d63dd6dc";
   };
 
-  patches = [
-    # fix https://github.com/numpy/numpy/issues/19624
-    (fetchpatch {
-      url = "https://github.com/numpy/numpy/commit/ae279066d6bd253e8675428fac8946938b8d48d9.diff";
-      sha256 = "sha256-q8SoF/pMzLI4zYCx2YAZzR31cARlZXerNnBSevBO5pE=";
-    })
-  ] ++ lib.optionals python.hasDistutilsCxxPatch [
+  patches = lib.optionals python.hasDistutilsCxxPatch [
     # We patch cpython/distutils to fix https://bugs.python.org/issue1222585
     # Patching of numpy.distutils is needed to prevent it from undoing the
     # patch to distutils.
