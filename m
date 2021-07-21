From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.ap-normalize: use hackage sdist
Date: Wed, 21 Jul 2021 14:58:22 +0000
Message-ID: <130946.patch.3343fecc7423@nixpkgs.nixlore.dev>
In-Reply-To: <130946@nixpkgs.nixlore.dev>
References: <130946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130946/commits/3343fecc74232f23a5175fce442190101f141fcc
X-GitHub-Login: yaitskov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/misc/haskell/ap-normalize/default.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/misc/haskell/ap-normalize/default.nix b/pkgs/development/misc/haskell/ap-normalize/default.nix
index b333b7a2a4ba..4854be301868 100644
--- a/pkgs/development/misc/haskell/ap-normalize/default.nix
+++ b/pkgs/development/misc/haskell/ap-normalize/default.nix
@@ -1,15 +1,8 @@
-{ mkDerivation, base, fetchgit, inspection-testing, lib
-, transformers
-}:
+{ mkDerivation, base, inspection-testing, lib, transformers }:
 mkDerivation {
   pname = "ap-normalize";
   version = "0.1.0.1";
-  src = fetchgit {
-    url = "https://gitlab.com/lysxia/ap-normalize.git";
-    sha256 = "0xfr00dy5qiisiwkhbmmisbv3zmfak5i8fx3b9ymxswxwvvbhjnc";
-    rev = "ed521b63f02f1fe7d4e4ec5f8c5de2d4f76ab017";
-    fetchSubmodules = true;
-  };
+  sha256 = "820613b12ce759c8c8a254c78a0e4c474b2cd4cfd08fc0c1d4d5584c58ff2288";
   libraryHaskellDepends = [ base ];
   testHaskellDepends = [ base inspection-testing transformers ];
   description = "Self-normalizing applicative expressions";
