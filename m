From: "Rhys Davies" <rhys@memes.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fend: fix build on aarch64-darwin
Date: Wed, 16 Mar 2022 04:06:23 +0000
Message-ID: <164355.patch.884f79ac93ba@nixpkgs.nixlore.dev>
In-Reply-To: <164355@nixpkgs.nixlore.dev>
References: <164355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164355/commits/884f79ac93ba64765599876b7daeff3a065f3134
X-GitHub-Login: rhysmdnz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/fend/default.nix | 4 +++-
 pkgs/top-level/all-packages.nix  | 4 +++-
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/fend/default.nix b/pkgs/tools/misc/fend/default.nix
index 94429323e091..d1d835a83550 100644
--- a/pkgs/tools/misc/fend/default.nix
+++ b/pkgs/tools/misc/fend/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchFromGitHub, rustPlatform }:
+{ stdenv, lib, fetchFromGitHub, rustPlatform, Security }:
 
 rustPlatform.buildRustPackage rec {
   pname = "fend";
@@ -19,6 +19,8 @@ rustPlatform.buildRustPackage rec {
     [[ "$($out/bin/fend "1 km to m")" = "1000 m" ]]
   '';
 
+  buildInputs = lib.optionals stdenv.isDarwin [ Security ];
+
   meta = with lib; {
     description = "Arbitrary-precision unit-aware calculator";
     homepage = "https://github.com/printfn/fend";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 38fa936a3b11..bfda700b2f9f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5426,7 +5426,9 @@ with pkgs;
 
   feedreader = callPackage ../applications/networking/feedreaders/feedreader {};
 
-  fend = callPackage ../tools/misc/fend { };
+  fend = callPackage ../tools/misc/fend {
+    inherit (darwin.apple_sdk.frameworks) Security;
+  };
 
   ferm = callPackage ../tools/networking/ferm { };
 
