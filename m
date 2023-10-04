From: "Aidan Gauland" <aidalgol@fastmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] nushellPlugins: fix update script
Date: Wed, 04 Oct 2023 08:23:50 +0000
Message-ID: <258961.patch.8ab0ec3d084b@nixpkgs.nixlore.dev>
In-Reply-To: <258961@nixpkgs.nixlore.dev>
References: <258961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258961/commits/8ab0ec3d084be00843e10400e77267f85bb1cc2b
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because of inheriting the version attribute from nushell, we need to
tell the updater script to ignore the version and check the hash anyway.
---
 pkgs/shells/nushell/plugins/formats.nix | 5 ++++-
 pkgs/shells/nushell/plugins/gstat.nix   | 5 ++++-
 pkgs/shells/nushell/plugins/query.nix   | 5 ++++-
 3 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/shells/nushell/plugins/formats.nix b/pkgs/shells/nushell/plugins/formats.nix
index 2009e911e405..5f75951b8c95 100644
--- a/pkgs/shells/nushell/plugins/formats.nix
+++ b/pkgs/shells/nushell/plugins/formats.nix
@@ -21,7 +21,10 @@ rustPlatform.buildRustPackage rec {
     cargo test --manifest-path crates/nu_plugin_formats/Cargo.toml
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    # Skip the version check and only check the hash because we inherit version from nushell.
+    extraArgs = [ "--version=skip" ];
+  };
 
   meta = with lib; {
     description = "A formats plugin for Nushell";
diff --git a/pkgs/shells/nushell/plugins/gstat.nix b/pkgs/shells/nushell/plugins/gstat.nix
index 6b687817fb25..bf788098a5eb 100644
--- a/pkgs/shells/nushell/plugins/gstat.nix
+++ b/pkgs/shells/nushell/plugins/gstat.nix
@@ -21,7 +21,10 @@ rustPlatform.buildRustPackage rec {
     cargo test --manifest-path crates/nu_plugin_gstat/Cargo.toml
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    # Skip the version check and only check the hash because we inherit version from nushell.
+    extraArgs = [ "--version=skip" ];
+  };
 
   meta = with lib; {
     description = "A git status plugin for Nushell";
diff --git a/pkgs/shells/nushell/plugins/query.nix b/pkgs/shells/nushell/plugins/query.nix
index 4f96247bafc3..25097a5d6297 100644
--- a/pkgs/shells/nushell/plugins/query.nix
+++ b/pkgs/shells/nushell/plugins/query.nix
@@ -19,7 +19,10 @@ rustPlatform.buildRustPackage {
     cargo test --manifest-path crates/nu_plugin_query/Cargo.toml
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    # Skip the version check and only check the hash because we inherit version from nushell.
+    extraArgs = [ "--version=skip" ];
+  };
 
   meta = with lib; {
     description = "A Nushell plugin to query JSON, XML, and various web data";
