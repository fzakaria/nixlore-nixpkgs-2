From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pytorch: don't install test binaries
Date: Thu, 08 Apr 2021 14:24:57 +0000
Message-ID: <118818.patch.871a97b6df0f@nixpkgs.nixlore.dev>
In-Reply-To: <118818@nixpkgs.nixlore.dev>
References: <118818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118818/commits/871a97b6df0f618ab338c66212392e0116c8adbb
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytorch/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
index 145c9a240750..56949a8167b7 100644
--- a/pkgs/development/python-modules/pytorch/default.nix
+++ b/pkgs/development/python-modules/pytorch/default.nix
@@ -269,6 +269,7 @@ in buildPythonPackage rec {
 
     mkdir $lib
     cp -r $out/${python.sitePackages}/torch/lib     $lib/lib
+    rm -r $out/${python.sitePackages}/torch/test
   '';
 
   postFixup = lib.optionalString stdenv.isDarwin ''
