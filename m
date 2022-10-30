From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] iroh: darwin build
Date: Sun, 30 Oct 2022 17:12:02 +0000
Message-ID: <198678.patch.be6ca3b1b4cb@nixpkgs.nixlore.dev>
In-Reply-To: <198678@nixpkgs.nixlore.dev>
References: <198678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198678/commits/be6ca3b1b4cb3a3154df558d516828f55feeefc4
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/iroh/default.nix | 6 +++++-
 pkgs/top-level/all-packages.nix               | 2 +-
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/iroh/default.nix b/pkgs/applications/networking/iroh/default.nix
index 9b7cbce179a6..515ed7e8f605 100644
--- a/pkgs/applications/networking/iroh/default.nix
+++ b/pkgs/applications/networking/iroh/default.nix
@@ -7,6 +7,7 @@
 , llvmPackages
 , rocksdb
 , Security
+, DiskArbitration
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -32,7 +33,10 @@ rustPlatform.buildRustPackage rec {
     llvmPackages.clang
   ];
   buildInputs = [
-  ] ++ lib.optionals stdenv.isDarwin [ Security ];
+  ] ++ lib.optionals stdenv.isDarwin [
+    Security
+    DiskArbitration
+  ];
 
   LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4cc9ac1306d7..392a480105f0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14224,7 +14224,7 @@ with pkgs;
   intercal = callPackage ../development/compilers/intercal { };
 
   iroh = callPackage ../applications/networking/iroh {
-    inherit (darwin.apple_sdk.frameworks) Security;
+    inherit (darwin.apple_sdk.frameworks) Security DiskArbitration;
   };
 
   irony-server = callPackage ../development/tools/irony-server {
