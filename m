From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fixup! iroh: darwin build
Date: Sun, 30 Oct 2022 17:12:03 +0000
Message-ID: <198678.patch.01c62d9f2c14@nixpkgs.nixlore.dev>
In-Reply-To: <198678@nixpkgs.nixlore.dev>
References: <198678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198678/commits/01c62d9f2c141712215b0a0cb06f884438b75ea8
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/iroh/default.nix | 2 ++
 pkgs/top-level/all-packages.nix               | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/iroh/default.nix b/pkgs/applications/networking/iroh/default.nix
index 515ed7e8f605..3fdd92d79394 100644
--- a/pkgs/applications/networking/iroh/default.nix
+++ b/pkgs/applications/networking/iroh/default.nix
@@ -8,6 +8,7 @@
 , rocksdb
 , Security
 , DiskArbitration
+, Foundation
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -36,6 +37,7 @@ rustPlatform.buildRustPackage rec {
   ] ++ lib.optionals stdenv.isDarwin [
     Security
     DiskArbitration
+    Foundation
   ];
 
   LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 392a480105f0..c3a435ed3cb6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14224,7 +14224,7 @@ with pkgs;
   intercal = callPackage ../development/compilers/intercal { };
 
   iroh = callPackage ../applications/networking/iroh {
-    inherit (darwin.apple_sdk.frameworks) Security DiskArbitration;
+    inherit (darwin.apple_sdk.frameworks) Security DiskArbitration Foundation;
   };
 
   irony-server = callPackage ../development/tools/irony-server {
