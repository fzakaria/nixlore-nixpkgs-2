From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/23] moon: fix build
Date: Wed, 14 Jun 2023 23:33:51 +0000
Message-ID: <237849.patch.00000000d2d3@nixpkgs.nixlore.dev>
In-Reply-To: <237849@nixpkgs.nixlore.dev>
References: <237849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237849/commits/00000000d2d3df2ace785c24881aae5c48d41ae6
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/tools/build-managers/moon/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/build-managers/moon/default.nix b/pkgs/development/tools/build-managers/moon/default.nix
index 16e4f5c274a5..fcc28850739d 100644
--- a/pkgs/development/tools/build-managers/moon/default.nix
+++ b/pkgs/development/tools/build-managers/moon/default.nix
@@ -5,6 +5,7 @@
 , stdenv
 , openssl
 , pkg-config
+, zstd
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -24,10 +25,12 @@ rustPlatform.buildRustPackage rec {
     RUSTFLAGS = "-C strip=symbols";
   };
 
-  buildInputs = [ openssl ] ++
-    lib.optionals stdenv.isDarwin [
-      darwin.apple_sdk.frameworks.Security
-      darwin.apple_sdk.frameworks.SystemConfiguration
+  buildInputs = [
+    openssl
+    zstd
+  ] ++ lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.Security
+    darwin.apple_sdk.frameworks.SystemConfiguration
   ];
   nativeBuildInputs = [ pkg-config ];
 
