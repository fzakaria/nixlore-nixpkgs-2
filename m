From: "Delan Azabani" <delan@azabani.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] bore: inherit darwin buildInputs; postInstall; no mainProgram; style
Date: Mon, 05 Jul 2021 03:28:14 +0000
Message-ID: <129295.patch.601f221d7ed3@nixpkgs.nixlore.dev>
In-Reply-To: <129295@nixpkgs.nixlore.dev>
References: <129295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129295/commits/601f221d7ed399e5857ca1936c1339ea0e17c6c6
X-GitHub-Login: delan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/bore/default.nix | 10 +++++-----
 pkgs/top-level/all-packages.nix        |  5 ++++-
 2 files changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/networking/bore/default.nix b/pkgs/tools/networking/bore/default.nix
index a65473a8a9ac..365b66c5d9d0 100644
--- a/pkgs/tools/networking/bore/default.nix
+++ b/pkgs/tools/networking/bore/default.nix
@@ -1,4 +1,5 @@
-{ lib, stdenv, rustPlatform, fetchFromBitbucket, llvmPackages, darwin, installShellFiles }:
+{ lib, stdenv, rustPlatform, fetchFromBitbucket, llvmPackages, Libsystem, SystemConfiguration, installShellFiles }:
+
 rustPlatform.buildRustPackage rec {
   pname = "bore";
   version = "0.3.3";
@@ -21,13 +22,13 @@ rustPlatform.buildRustPackage rec {
   ];
 
   buildInputs = lib.optional stdenv.isDarwin [
-    darwin.Libsystem
-    darwin.apple_sdk.frameworks.SystemConfiguration
+    Libsystem
+    SystemConfiguration
   ];
 
   LIBCLANG_PATH="${llvmPackages.libclang.lib}/lib";
 
-  preFixup = ''
+  postInstall = ''
     installManPage $src/bore/doc/bore.1
   '';
 
@@ -43,6 +44,5 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://crates.io/crates/bore";
     license = licenses.isc;
     maintainers = [ maintainers.delan ];
-    mainProgram = "bore";
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1095bbfa794f..2c02436648bb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3821,7 +3821,10 @@ in
 
   agebox = callPackage ../tools/security/agebox { };
 
-  bore = callPackage ../tools/networking/bore { };
+  bore = callPackage ../tools/networking/bore {
+    inherit (darwin) Libsystem;
+    inherit (darwin.apple_sdk.frameworks) SystemConfiguration;
+  };
 
   brotli = callPackage ../tools/compression/brotli { };
 
