From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wordcraft: 0.19.1 -> 0.21.0
Date: Sun, 13 Dec 2026 06:49:33 +0000
Message-ID: <601716.patch.26f838b54cfb@nixpkgs.nixlore.dev>
In-Reply-To: <601716@nixpkgs.nixlore.dev>
References: <601716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601716/commits/26f838b54cfb58675ef61282aa4636eddc9c16e1
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/storytold/wordcraft/releases/tag/v0.21.0
(cherry picked from commit f635c03319655834a4a68d174d8f1b17bac43d4b)
---
 pkgs/by-name/wo/wordcraft/package.nix | 27 +++++++++++++++++++++++----
 1 file changed, 23 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/wo/wordcraft/package.nix b/pkgs/by-name/wo/wordcraft/package.nix
index 50b9c3c4012a..bb100f1cea84 100644
--- a/pkgs/by-name/wo/wordcraft/package.nix
+++ b/pkgs/by-name/wo/wordcraft/package.nix
@@ -36,10 +36,20 @@ let
     vulkan-loader
     dbus
   ];
+
+  # harfbuzz-subset-sys compiles HarfBuzz from `../../src` (the repo root, two
+  # levels above the crate), but cargo vendor only copies the crate directory.
+  # Keep this in sync with the harfbuzz rev in Cargo.lock.
+  harfbuzzSrc = fetchFromGitHub {
+    owner = "storytold";
+    repo = "harfbuzz";
+    rev = "f32ed1e548eaa8852bff47e49a90629a013a2faa";
+    hash = "sha256-PlEbAy24wV10hgRVj5hNVA+x9f6nR6ltWKOPC2LTDZw=";
+  };
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wordcraft";
-  version = "0.18.1";
+  version = "0.21.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -55,13 +65,22 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "storytold";
     repo = "wordcraft";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-n8BQIiX6C3D8pd8pil/reM/ffSW+cPEsI/OuQSUrYus=";
+    hash = "sha256-Qos4vrmK4DX8ZWrdjS/Y64/DbUxWjj3WgOE62qlUkg8=";
   };
 
-  cargoHash = "sha256-gsiSbjdpjKKtWfYr2xcyLiGWamy7qGGSKOraRvnaVAM=";
+  cargoHash = "sha256-a58tG5ymz3kNeEwjGXchuc43pWskIN+MD/ToOCoy9Rw=";
 
   postPatch = ''
-    sed -i -E '/^(egui_demo_lib|egui_inspection|egui_system_font_provider) = /d' Cargo.toml
+    # [[patch.unused]] entries in Cargo.toml (egui forks, hayro) break cargo --offline in the sandbox.
+    sed -i -E '/^(egui_demo_lib|egui_inspection|egui_system_font_provider|hayro) = /d' Cargo.toml
+
+    # The vendored harfbuzz-subset-sys compiles HarfBuzz from `../../src`; give it
+    # the source tree that cargo vendor does not copy.
+    cp -R ${harfbuzzSrc}/src "$cargoDepsCopy/src"
+
+    # No upstream opt-out yet: https://github.com/storytold/craft-libs/issues/492
+    substituteInPlace apps/wordcraft/src/main.rs \
+      --replace-fail 'app.set_startup_update_check(true);' 'app.set_startup_update_check(false);'
   '';
 
   cargoBuildFlags = [
