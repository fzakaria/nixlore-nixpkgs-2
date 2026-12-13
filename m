From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] irori-unwrapped: 1.6.0 -> 1.6.5
Date: Sun, 13 Dec 2026 04:44:31 +0000
Message-ID: <601674.patch.46b77cd65bf5@nixpkgs.nixlore.dev>
In-Reply-To: <601674@nixpkgs.nixlore.dev>
References: <601674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601674/commits/46b77cd65bf5546b1f7e80a38c07dbe7fe5ed7f0
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/irori-app/irori/compare/v1.6.0...v1.6.5

Changelog: https://github.com/irori-app/irori/releases/tag/v1.6.5
---
 pkgs/by-name/ir/irori-unwrapped/package.nix | 16 +++-------------
 1 file changed, 3 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ir/irori-unwrapped/package.nix b/pkgs/by-name/ir/irori-unwrapped/package.nix
index 56c02a29c3ba..2590b4409847 100644
--- a/pkgs/by-name/ir/irori-unwrapped/package.nix
+++ b/pkgs/by-name/ir/irori-unwrapped/package.nix
@@ -9,7 +9,6 @@
   cacert,
   curl,
   desktop-file-utils,
-  fetchpatch2,
   ffmpeg,
   fontconfig,
   freetype,
@@ -52,7 +51,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "irori-unwrapped";
-  version = "1.6.0";
+  version = "1.6.5";
 
   __structuredAttrs = true;
 
@@ -60,18 +59,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "irori-app";
     repo = "irori";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-i2DNwg7CjmHlh1pfRBxrsRGw32Krsbl+dIM1CksWIx0=";
+    hash = "sha256-W/l3E7ccP+wu7z8Dqo29ZOBHJNAhmR02gImLrLWc6tw=";
   };
 
-  patches = [
-    # fixes launching during setup, remove on next release
-    (fetchpatch2 {
-      url = "https://github.com/irori-app/irori/commit/91209bebb214b729ebe9388902271f847336e420.patch?full_index=1";
-      hash = "sha256-ZAKlVTdq5BbhwHlM02X6ekAeaq6G/IIdc1Z7GssiSOU=";
-      name = "fix-launch-during-prepare.patch";
-    })
-  ];
-
   nativeBuildInputs = [
     makeBinaryWrapper
     pkg-config
@@ -93,7 +83,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     webkitgtk_4_1
   ];
 
-  cargoHash = "sha256-bO6hULHI1tu8QJAuFRqn/7ie0S0/5vYwhCSvV1byC3c=";
+  cargoHash = "sha256-TWZwo3cxGHxm1/Fo0/UYWV8VJ6w9UDmqllElyVtcKWo=";
 
   env = {
     CARGO_PROFILE_RELEASE_CODEGEN_UNITS = "16";
