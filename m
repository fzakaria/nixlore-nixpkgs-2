From: "Sander" <hey@sandydoo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] meilisearch: fix build on x86_64-darwin
Date: Sun, 28 May 2023 20:06:31 +0000
Message-ID: <234678.patch.c7114ec51a45@nixpkgs.nixlore.dev>
In-Reply-To: <234678@nixpkgs.nixlore.dev>
References: <234678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234678/commits/c7114ec51a454c0b1d4c6bb552580ea6af58610a
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/search/meilisearch/default.nix | 4 ++--
 pkgs/top-level/all-packages.nix             | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/search/meilisearch/default.nix b/pkgs/servers/search/meilisearch/default.nix
index 9870d743af1b..2fe4d5414b65 100644
--- a/pkgs/servers/search/meilisearch/default.nix
+++ b/pkgs/servers/search/meilisearch/default.nix
@@ -2,9 +2,9 @@
 , lib
 , rustPlatform
 , fetchFromGitHub
-, Security
 , DiskArbitration
 , Foundation
+, Security
 , nixosTests
 , nix-update-script
 }:
@@ -40,9 +40,9 @@ rustPlatform.buildRustPackage {
   buildNoDefaultFeatures = true;
 
   buildInputs = lib.optionals stdenv.isDarwin [
-    Security
     DiskArbitration
     Foundation
+    Security
   ];
 
   passthru = {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index feac7c4a2d94..9cad757ba475 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9371,7 +9371,7 @@ with pkgs;
   };
 
   meilisearch = callPackage ../servers/search/meilisearch {
-    inherit (darwin.apple_sdk.frameworks) Security DiskArbitration Foundation;
+    inherit (darwin.apple_sdk_11_0.frameworks) DiskArbitration Foundation Security;
   };
 
   memtester = callPackage ../tools/system/memtester { };
