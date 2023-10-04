From: "Aidan Gauland" <aidalgol@fastmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] nushellPlugins: add passthru.updateScript to all packages
Date: Wed, 04 Oct 2023 08:23:48 +0000
Message-ID: <258961.patch.8eb107ec618c@nixpkgs.nixlore.dev>
In-Reply-To: <258961@nixpkgs.nixlore.dev>
References: <258961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258961/commits/8eb107ec618c3054808ed30d690e2280681f1571
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/nushell/plugins/formats.nix | 2 ++
 pkgs/shells/nushell/plugins/gstat.nix   | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/shells/nushell/plugins/formats.nix b/pkgs/shells/nushell/plugins/formats.nix
index b1bcacc33df4..9268b191e37d 100644
--- a/pkgs/shells/nushell/plugins/formats.nix
+++ b/pkgs/shells/nushell/plugins/formats.nix
@@ -5,6 +5,7 @@
 , pkg-config
 , IOKit
 , Foundation
+, nix-update-script
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -17,6 +18,7 @@ rustPlatform.buildRustPackage rec {
   checkPhase = ''
     cargo test --manifest-path crates/nu_plugin_formats/Cargo.toml
   '';
+  passthru.updateScript = nix-update-script { };
   meta = with lib; {
     description = "A formats plugin for Nushell";
     homepage = "https://github.com/nushell/nushell/tree/${version}/crates/nu_plugin_formats";
diff --git a/pkgs/shells/nushell/plugins/gstat.nix b/pkgs/shells/nushell/plugins/gstat.nix
index 7cabc74cff9c..f4dad7215599 100644
--- a/pkgs/shells/nushell/plugins/gstat.nix
+++ b/pkgs/shells/nushell/plugins/gstat.nix
@@ -5,6 +5,7 @@
 , nushell
 , pkg-config
 , Security
+, nix-update-script
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -17,6 +18,7 @@ rustPlatform.buildRustPackage rec {
   checkPhase = ''
     cargo test --manifest-path crates/nu_plugin_gstat/Cargo.toml
   '';
+  passthru.updateScript = nix-update-script { };
   meta = with lib; {
     description = "A git status plugin for Nushell";
     homepage = "https://github.com/nushell/nushell/tree/${version}/crates/nu_plugin_gstat";
