From: "Daniil Iaitskov" <daniil.iaitskov@soostone.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ap-normalize: 0.1.0.0 -> 0.1.0.1
Date: Wed, 21 Jul 2021 14:58:21 +0000
Message-ID: <130946.patch.1ca8541be332@nixpkgs.nixlore.dev>
In-Reply-To: <130946@nixpkgs.nixlore.dev>
References: <130946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130946/commits/1ca8541be332bac21a8527533a76c2aa870599f3
X-GitHub-Login: yaitskov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/non-hackage-packages.nix    |  2 ++
 .../misc/haskell/ap-normalize/default.nix       | 17 +++++++++++++++++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/development/misc/haskell/ap-normalize/default.nix

diff --git a/pkgs/development/haskell-modules/non-hackage-packages.nix b/pkgs/development/haskell-modules/non-hackage-packages.nix
index 1e657d89a17f..e8007a91d036 100644
--- a/pkgs/development/haskell-modules/non-hackage-packages.nix
+++ b/pkgs/development/haskell-modules/non-hackage-packages.nix
@@ -47,5 +47,7 @@ self: super: {
   # Generated with:
   # nix-shell -I nixpkgs=$PWD -p cabal-install -p cabal2nix --run 'cabal update; cabal2nix cabal://arion-compose > pkgs/applications/virtualization/arion/arion-compose.nix'
   arion-compose = self.callPackage ../../applications/virtualization/arion/arion-compose.nix {};
+  # cabal2nix cabal://ap-normalize-0.1.0.1
+  ap-normalize = self.callPackage ../misc/haskell/ap-normalize {};
 
 }
diff --git a/pkgs/development/misc/haskell/ap-normalize/default.nix b/pkgs/development/misc/haskell/ap-normalize/default.nix
new file mode 100644
index 000000000000..b333b7a2a4ba
--- /dev/null
+++ b/pkgs/development/misc/haskell/ap-normalize/default.nix
@@ -0,0 +1,17 @@
+{ mkDerivation, base, fetchgit, inspection-testing, lib
+, transformers
+}:
+mkDerivation {
+  pname = "ap-normalize";
+  version = "0.1.0.1";
+  src = fetchgit {
+    url = "https://gitlab.com/lysxia/ap-normalize.git";
+    sha256 = "0xfr00dy5qiisiwkhbmmisbv3zmfak5i8fx3b9ymxswxwvvbhjnc";
+    rev = "ed521b63f02f1fe7d4e4ec5f8c5de2d4f76ab017";
+    fetchSubmodules = true;
+  };
+  libraryHaskellDepends = [ base ];
+  testHaskellDepends = [ base inspection-testing transformers ];
+  description = "Self-normalizing applicative expressions";
+  license = lib.licenses.mit;
+}
