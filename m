From: "Sander" <hey@sandydoo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] meilisearch: remove unused darwin frameworks
Date: Sun, 28 May 2023 20:06:32 +0000
Message-ID: <234678.patch.82b12bc8613b@nixpkgs.nixlore.dev>
In-Reply-To: <234678@nixpkgs.nixlore.dev>
References: <234678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234678/commits/82b12bc8613b910f2bb6a37acb70a54514f4b3f2
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/search/meilisearch/default.nix | 4 ----
 pkgs/top-level/all-packages.nix             | 2 +-
 2 files changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/servers/search/meilisearch/default.nix b/pkgs/servers/search/meilisearch/default.nix
index 2fe4d5414b65..95363391f114 100644
--- a/pkgs/servers/search/meilisearch/default.nix
+++ b/pkgs/servers/search/meilisearch/default.nix
@@ -2,8 +2,6 @@
 , lib
 , rustPlatform
 , fetchFromGitHub
-, DiskArbitration
-, Foundation
 , Security
 , nixosTests
 , nix-update-script
@@ -40,8 +38,6 @@ rustPlatform.buildRustPackage {
   buildNoDefaultFeatures = true;
 
   buildInputs = lib.optionals stdenv.isDarwin [
-    DiskArbitration
-    Foundation
     Security
   ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9cad757ba475..ea6a94b1efb1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9371,7 +9371,7 @@ with pkgs;
   };
 
   meilisearch = callPackage ../servers/search/meilisearch {
-    inherit (darwin.apple_sdk_11_0.frameworks) DiskArbitration Foundation Security;
+    inherit (darwin.apple_sdk_11_0.frameworks) Security;
   };
 
   memtester = callPackage ../tools/system/memtester { };
