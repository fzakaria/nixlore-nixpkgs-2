From: "Ian Macalinao" <ian@moving.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] add z3 prover tests
Date: Sun, 28 Aug 2022 16:33:32 +0000
Message-ID: <188655.patch.4cd89d4610b0@nixpkgs.nixlore.dev>
In-Reply-To: <188655@nixpkgs.nixlore.dev>
References: <188655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188655/commits/4cd89d4610b094fa5c7d11efc811f8c5272e6f9a
X-GitHub-Login: macalinao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/move/move-cli/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/move/move-cli/default.nix b/pkgs/development/tools/move/move-cli/default.nix
index 536cef569915..5bdcea64ae6e 100644
--- a/pkgs/development/tools/move/move-cli/default.nix
+++ b/pkgs/development/tools/move/move-cli/default.nix
@@ -12,13 +12,14 @@
 , AppKit
 , System
   # Prover dependencies
-, z3
+, z3_4_11
 , icu
 , boogie
 , dotnet-sdk
 }:
 
 let
+  z3 = z3_4_11;
   common = { buildFeatures ? [ ] }:
     let
       # Default to not running tests.
@@ -29,8 +30,7 @@ let
       # `dotnet-sdk` only works on 64-bit systems, so we can't run
       # the Move prover on `i686`.
       # Exclude Move prover tests until z3 4.11 is on Nixpkgs
-      # installProver = !stdenv.isi686;
-      installProver = false;
+      installProver = !stdenv.isi686;
     in
     rustPlatform.buildRustPackage rec {
       inherit buildFeatures doCheck;
@@ -45,7 +45,6 @@ let
       };
 
       cargoSha256 = "sha256-BTbChMtwSD5GIHLXUaEMlk3PMMh7jgR9yWk2W4J4El8=";
-      verifyCargoDeps = true;
 
       nativeBuildInputs = [ pkg-config ];
       buildInputs = [ openssl zlib git ] ++ (lib.optionals stdenv.isDarwin ([
