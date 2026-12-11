From: "Andrew Prokhorenkov" <andrew.prokhorenkov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codex: 0.175.0 -> 0.177.4
Date: Fri, 11 Dec 2026 16:30:39 +0000
Message-ID: <600896.patch.f703eb9ad19f@nixpkgs.nixlore.dev>
In-Reply-To: <600896@nixpkgs.nixlore.dev>
References: <600896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600896/commits/f703eb9ad19fcbb93e8f4df754e84fd6f33a70be
X-GitHub-Login: m0nhawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codex/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
index 2928f54b0747..58839f889dc3 100644
--- a/pkgs/by-name/co/codex/package.nix
+++ b/pkgs/by-name/co/codex/package.nix
@@ -72,21 +72,21 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "codex";
-  version = "0.175.0";
+  version = "0.177.4";
 
   src = fetchFromGitHub {
     owner = "openai";
     repo = "codex";
     rev = finalAttrs.buildCommit;
-    hash = "sha256-LKMtupZo+jW1wm+xZQYoWH6YUeEil71sVrdVUQDe1fo=";
+    hash = "sha256-KPYgvk+sJ68urq3E+J/HlvAhv18s21kSCJ0f+z62ABA=";
   };
 
   # Matching client/helper stamps; build_id() requires a full commit SHA.
-  buildCommit = "e238de1bcd1053af0d24da373a37391f5dd4df63";
+  buildCommit = "50c90d2e9294930c2a5ee77eb106498f1e2a096e";
 
   sourceRoot = "${finalAttrs.src.name}/codex-rs";
 
-  cargoHash = "sha256-djG9FMcOASdj817K+L/IXQdiMhFHh0NJZaE/TrnmnjU=";
+  cargoHash = "sha256-VhI0Y14sF+WoMW8TF6tJe1/Km1qcJ0P582tU1Z3zsqs=";
   # Disable bundled Opus so OPUS_LIB_DIR selects nixpkgs' libopus.
   cargoDeps =
     (rustPlatform.fetchCargoVendor {
