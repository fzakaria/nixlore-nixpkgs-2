From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/23] meilisearch: fix build, format
Date: Wed, 14 Jun 2023 23:33:44 +0000
Message-ID: <237849.patch.5500dd299fba@nixpkgs.nixlore.dev>
In-Reply-To: <237849@nixpkgs.nixlore.dev>
References: <237849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237849/commits/5500dd299fba2f26617f218b53490c7fe356a04c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/search/meilisearch/default.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/search/meilisearch/default.nix b/pkgs/servers/search/meilisearch/default.nix
index 7c8d76d01ac0..4c47a6314640 100644
--- a/pkgs/servers/search/meilisearch/default.nix
+++ b/pkgs/servers/search/meilisearch/default.nix
@@ -2,7 +2,9 @@
 , lib
 , rustPlatform
 , fetchFromGitHub
+, pkg-config
 , Security
+, zstd
 , nixosTests
 , nix-update-script
 }:
@@ -37,15 +39,19 @@ rustPlatform.buildRustPackage {
   # Default features include mini dashboard which downloads something from the internet.
   buildNoDefaultFeatures = true;
 
-  buildInputs = lib.optionals stdenv.isDarwin [
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    zstd
+  ] ++ lib.optionals stdenv.isDarwin [
     Security
   ];
 
   passthru = {
     updateScript = nix-update-script { };
-    tests = {
-      meilisearch = nixosTests.meilisearch;
-    };
+    tests = { inherit (nixosTests) meilisearch; };
   };
 
   # Tests will try to compile with mini-dashboard features which downloads something from the internet.
