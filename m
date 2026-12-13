From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flake-checker: 0.2.15 -> 0.2.16
Date: Sun, 13 Dec 2026 13:40:33 +0000
Message-ID: <601861.patch.50d9f25e8e51@nixpkgs.nixlore.dev>
In-Reply-To: <601861@nixpkgs.nixlore.dev>
References: <601861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601861/commits/50d9f25e8e51b35225a0da8bab2a877dd8871de6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/DeterminateSystems/flake-checker/compare/v0.2.15...v0.2.16

Changelog: https://github.com/DeterminateSystems/flake-checker/releases/tag/v0.2.16
(cherry picked from commit f011c7b1ad402f38f1645029273a3d706ac66adb)
---
 pkgs/by-name/fl/flake-checker/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fl/flake-checker/package.nix b/pkgs/by-name/fl/flake-checker/package.nix
index d4eb3195f39b..cfc54258180c 100644
--- a/pkgs/by-name/fl/flake-checker/package.nix
+++ b/pkgs/by-name/fl/flake-checker/package.nix
@@ -3,25 +3,29 @@
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
+  aws-lc,
   zstd,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "flake-checker";
-  version = "0.2.15";
+  version = "0.2.16";
 
   src = fetchFromGitHub {
     owner = "DeterminateSystems";
     repo = "flake-checker";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-J0RAJJdpKYgMeV8+aojCRKVkXWa4PzdaAJHLjZInB4E=";
+    hash = "sha256-+yW/01TJnzyhj4YPtbvQ4Fz6cB7OFb32MzTA/CstuGM=";
   };
 
-  cargoHash = "sha256-8iHYK8Pf1P4TlfCkFVMeco/sldzAU40jLfod1qcucPg=";
+  cargoHash = "sha256-gkRxnsgH7JHrPHcN++WmmEOdcqB/NyjUv5ZyBkAk+ZU=";
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ zstd ];
+  buildInputs = [
+    aws-lc
+    zstd
+  ];
 
   meta = {
     description = "Health checks for your Nix flakes";
