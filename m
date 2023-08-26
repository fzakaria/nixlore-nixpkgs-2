From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] cosmic-comp: fix cross compilation
Date: Sat, 26 Aug 2023 08:58:10 +0000
Message-ID: <251555.patch.2404ba476188@nixpkgs.nixlore.dev>
In-Reply-To: <251555@nixpkgs.nixlore.dev>
References: <251555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251555/commits/2404ba476188699daa85defada565e7ea2f162dc
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the change suggested here:

- https://github.com/NixOS/nixpkgs/pull/251365#discussion_r1306379578
---
 .../window-managers/cosmic/applets/default.nix        | 11 +++++++++--
 .../window-managers/cosmic/panel/default.nix          | 11 +++++++++--
 2 files changed, 18 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/window-managers/cosmic/applets/default.nix b/pkgs/applications/window-managers/cosmic/applets/default.nix
index 6c0d2a04461d0..3232729c99634 100644
--- a/pkgs/applications/window-managers/cosmic/applets/default.nix
+++ b/pkgs/applications/window-managers/cosmic/applets/default.nix
@@ -4,7 +4,7 @@
 , util-linux
 }:
 
-stdenv.mkDerivation {
+rustPlatform.buildRustPackage {
   pname = "cosmic-applets";
   version = "unstable-2023-08-23";
 
@@ -15,7 +15,7 @@ stdenv.mkDerivation {
     hash = "sha256-gf8xf/vzVw3yg+LpmOR+z7VJQtEoMEJ+CFO2vgMmFtM=";
   };
 
-  cargoDeps = rustPlatform.importCargoLock {
+  cargoLock = {
     lockFile = ./Cargo.lock;
     outputHashes = {
       "accesskit-0.11.0" = "sha256-/6KUCH1CwMHd5YEMOpAdVeAxpjl9JvrzDA4Xnbd1D9k=";
@@ -39,6 +39,7 @@ stdenv.mkDerivation {
   buildInputs = [ dbus glib libxkbcommon pulseaudio wayland ];
 
   justFlags = [ "--set" "prefix" (placeholder "out") ];
+  dontUseJustBuild = 1;  # we need to let cargo-setup-hook do this; it knows the correct flags
 
   # Force linking to libwayland-client, which is always dlopen()ed.
   "CARGO_TARGET_${rust.lib.toRustTargetForUseInEnvVars stdenv.hostPlatform}_RUSTFLAGS" = map (a: "-C link-arg=${a}") [
@@ -47,6 +48,12 @@ stdenv.mkDerivation {
     "-Wl,--pop-state"
   ];
 
+  # upstream justfile `install` target does not understand non-native compilation
+  preInstall = lib.optionalString (rust.lib.toRustTarget stdenv.buildPlatform != rust.lib.toRustTarget stdenv.hostPlatform) ''
+    rm -rf target/release
+    mv target/${rust.lib.toRustTarget stdenv.hostPlatform}/release target/release
+  '';
+
   passthru.updateScript = unstableGitUpdater { };
 
   meta = with lib; {
diff --git a/pkgs/applications/window-managers/cosmic/panel/default.nix b/pkgs/applications/window-managers/cosmic/panel/default.nix
index a102504ee1393..d598c7e717d80 100644
--- a/pkgs/applications/window-managers/cosmic/panel/default.nix
+++ b/pkgs/applications/window-managers/cosmic/panel/default.nix
@@ -3,7 +3,7 @@
 , unstableGitUpdater
 }:
 
-stdenv.mkDerivation {
+rustPlatform.buildRustPackage {
   pname = "cosmic-panel";
   version = "unstable-2023-08-03";
 
@@ -14,7 +14,7 @@ stdenv.mkDerivation {
     hash = "sha256-H3QuiP7Og69wm9yCX/uoSG0aQ3B/61q9Sdj+rW4KZMU=";
   };
 
-  cargoDeps = rustPlatform.importCargoLock {
+  cargoLock = {
     lockFile = ./Cargo.lock;
     outputHashes = {
       "cosmic-config-0.1.0" = "sha256-ENdQkLo4MSH/oe6vFr8qByWehch0nMngBr9/6hF7iVk=";
@@ -31,6 +31,7 @@ stdenv.mkDerivation {
   buildInputs = [ libglvnd libxkbcommon wayland ];
 
   justFlags = [ "--set" "prefix" (placeholder "out") ];
+  dontUseJustBuild = 1;  # we need to let cargo-setup-hook do this; it knows the correct flags
 
   # Force linking to libEGL, which is always dlopen()ed.
   "CARGO_TARGET_${rust.lib.toRustTargetForUseInEnvVars stdenv.hostPlatform}_RUSTFLAGS" = map (a: "-C link-arg=${a}") [
@@ -39,6 +40,12 @@ stdenv.mkDerivation {
     "-Wl,--pop-state"
   ];
 
+  # upstream justfile `install` target does not understand non-native compilation
+  preInstall = lib.optionalString (rust.lib.toRustTarget stdenv.buildPlatform != rust.lib.toRustTarget stdenv.hostPlatform) ''
+    rm -rf target/release
+    mv target/${rust.lib.toRustTarget stdenv.hostPlatform}/release target/release
+  '';
+
   passthru.updateScript = unstableGitUpdater { };
 
   meta = with lib; {
