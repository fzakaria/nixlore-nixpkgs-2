From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsonpath: 0.5.0 -> 0.5.1
Date: Mon, 03 Jul 2023 15:50:17 +0000
Message-ID: <241303.patch.b86bac63dcf9@nixpkgs.nixlore.dev>
In-Reply-To: <241303@nixpkgs.nixlore.dev>
References: <241303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241303/commits/b86bac63dcf9035635626d010b28359b383eb4ff
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/v0ldek/rsonpath/compare/v0.5.0...v0.5.1

Changelog: https://github.com/v0ldek/rsonpath/blob/v0.5.1/CHANGELOG.md
---
 pkgs/development/tools/misc/rsonpath/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/misc/rsonpath/default.nix b/pkgs/development/tools/misc/rsonpath/default.nix
index 4eca879eebd3..70a3ece26a39 100644
--- a/pkgs/development/tools/misc/rsonpath/default.nix
+++ b/pkgs/development/tools/misc/rsonpath/default.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "rsonpath";
-  version = "0.5.0";
+  version = "0.5.1";
 
   src = fetchFromGitHub {
     owner = "v0ldek";
     repo = "rsonpath";
     rev = "v${version}";
-    hash = "sha256-J/KdnPvGZb1Y1IgcjtU2ZxzurjoUjo3oKVnxGeNwHHc=";
+    hash = "sha256-1fopV2qWbWoCH5cT3s6vLxNTv5LgBm8bug0MJ9p7NmU=";
   };
 
-  cargoHash = "sha256-npnTXnRz2ktTc5c7p8vINdFwGJcbsRQ21D6lmtddl7Y=";
+  cargoHash = "sha256-4IFhUIP5MWNYoHoVi9tjRRzQrsdduiCnmVde5gctdsY=";
 
   buildNoDefaultFeatures = true;
   buildFeatures = [
@@ -25,6 +25,9 @@ rustPlatform.buildRustPackage rec {
     "simd"
   ];
 
+  cargoBuildFlags = [ "-p=rsonpath" ];
+  cargoTestFlags = cargoBuildFlags;
+
   meta = with lib; {
     description = "Blazing fast Rust JSONPath query engine";
     homepage = "https://github.com/v0ldek/rsonpath";
