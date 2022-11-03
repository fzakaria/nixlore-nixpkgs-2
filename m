From: "sioodmy" <sioodmy@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cloneit: fix build on darwin
Date: Thu, 03 Nov 2022 17:10:47 +0000
Message-ID: <199374.patch.165f4bfd9b63@nixpkgs.nixlore.dev>
In-Reply-To: <199374@nixpkgs.nixlore.dev>
References: <199374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199374/commits/165f4bfd9b634e4c35f602240d9c3e2f8cf328b8
X-GitHub-Login: sioodmy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/cloneit/default.nix | 9 +++++++--
 pkgs/top-level/all-packages.nix     | 4 +++-
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/cloneit/default.nix b/pkgs/tools/misc/cloneit/default.nix
index 0e4aea25fd60..1e0e94af8aaf 100644
--- a/pkgs/tools/misc/cloneit/default.nix
+++ b/pkgs/tools/misc/cloneit/default.nix
@@ -5,6 +5,7 @@
   pkg-config,
   stdenv,
   openssl,
+  Security,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "cloneit";
@@ -21,9 +22,13 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs = [pkg-config];
 
-  buildInputs = [openssl];
+  buildInputs =
+    [openssl]
+    ++ lib.optionals stdenv.isDarwin [
+      Security
+    ];
   meta = with lib; {
-    description = "A cli tool to download specific GitHub directories or files ";
+    description = "CLI tool to download specific GitHub directories or files";
     homepage = "https://github.com/alok8bb/cloneit";
     license = licenses.mit;
     maintainers = with maintainers; [sioodmy];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a5eaeaf8dae8..c37a6d781c8d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2493,7 +2493,9 @@ with pkgs;
 
   crcpp = callPackage ../development/libraries/crcpp { };
 
-  cloneit = callPackage ../tools/misc/cloneit { };
+  cloneit = callPackage ../tools/misc/cloneit {
+    inherit (darwin.apple_sdk.frameworks) Security;
+  };
 
   cudd = callPackage ../development/libraries/cudd { };
 
