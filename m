From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsonpath: 0.3.2 -> 0.3.3
Date: Wed, 29 Mar 2023 14:14:12 +0000
Message-ID: <223756.patch.57d3ce75ea5e@nixpkgs.nixlore.dev>
In-Reply-To: <223756@nixpkgs.nixlore.dev>
References: <223756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223756/commits/57d3ce75ea5e29b2c84a097dabaa9d7df28ffbb9
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/v0ldek/rsonpath/compare/v0.3.2...v0.3.3

Changelog: https://github.com/v0ldek/rsonpath/blob/v0.3.3/CHANGELOG.md
---
 pkgs/development/tools/misc/rsonpath/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/misc/rsonpath/default.nix b/pkgs/development/tools/misc/rsonpath/default.nix
index 8ff7bc02705a..b14c05351fa0 100644
--- a/pkgs/development/tools/misc/rsonpath/default.nix
+++ b/pkgs/development/tools/misc/rsonpath/default.nix
@@ -1,22 +1,22 @@
 { lib
+, stdenv
 , rustPlatform
 , fetchFromGitHub
-, withSimd ? true
-, stdenv
+, withSimd ? stdenv.isx86_64
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "rsonpath";
-  version = "0.3.2";
+  version = "0.3.3";
 
   src = fetchFromGitHub {
     owner = "v0ldek";
     repo = "rsonpath";
     rev = "v${version}";
-    hash = "sha256-ip8+Wy9rmTzFccmjYWb3Nk+gkq3g4e1ty/5+ldIOO10=";
+    hash = "sha256-kbtw8PhUecxIAxBdklbXtzS3P9o2aw8DCCJaC+vkNT0=";
   };
 
-  cargoHash = "sha256-5V0H2FeHI1SByzLsviOR+qHwYhZGiNmMawCTYjk2P24=";
+  cargoHash = "sha256-ZcnMpGgs/3VLdFsPPYzt2EkHNU26dvLnuOHy8OOtp0k=";
 
   buildNoDefaultFeatures = true;
   buildFeatures = [
@@ -31,7 +31,5 @@ rustPlatform.buildRustPackage rec {
     changelog = "https://github.com/v0ldek/rsonpath/blob/${src.rev}/CHANGELOG.md";
     license = licenses.mit;
     maintainers = with maintainers; [ figsoda ];
-    # build fails on platforms without simd support, even when withSimd = false
-    broken = !stdenv.isx86_64;
   };
 }
