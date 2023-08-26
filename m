From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] cosmic-comp: apply RUSTFLAGS only to hostPlatform binaries
Date: Sat, 26 Aug 2023 08:58:08 +0000
Message-ID: <251555.patch.f53054123256@nixpkgs.nixlore.dev>
In-Reply-To: <251555@nixpkgs.nixlore.dev>
References: <251555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251555/commits/f53054123256369f7c0fc78f1c40b43ee4e3e027
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/cosmic/applets/default.nix | 4 ++--
 pkgs/applications/window-managers/cosmic/comp/default.nix    | 4 ++--
 pkgs/applications/window-managers/cosmic/panel/default.nix   | 4 ++--
 3 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/window-managers/cosmic/applets/default.nix b/pkgs/applications/window-managers/cosmic/applets/default.nix
index 9b7f627fba482..cb52224a67842 100644
--- a/pkgs/applications/window-managers/cosmic/applets/default.nix
+++ b/pkgs/applications/window-managers/cosmic/applets/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, cargo, just, pkg-config, rustPlatform
+{ lib, stdenv, fetchFromGitHub, rust, cargo, just, pkg-config, rustPlatform
 , dbus, glib, libxkbcommon, pulseaudio, wayland
 , unstableGitUpdater
 , util-linux
@@ -41,7 +41,7 @@ stdenv.mkDerivation {
   justFlags = [ "--set" "prefix" (placeholder "out") ];
 
   # Force linking to libwayland-client, which is always dlopen()ed.
-  RUSTFLAGS = map (a: "-C link-arg=${a}") [
+  "CARGO_TARGET_${rust.lib.toRustTargetForUseInEnvVars stdenv.hostPlatform}_RUSTFLAGS" = map (a: "-C link-arg=${a}") [
     "-Wl,--push-state,--no-as-needed"
     "-lwayland-client"
     "-Wl,--pop-state"
diff --git a/pkgs/applications/window-managers/cosmic/comp/default.nix b/pkgs/applications/window-managers/cosmic/comp/default.nix
index 259b0bb3f2ee1..41c147ddb9592 100644
--- a/pkgs/applications/window-managers/cosmic/comp/default.nix
+++ b/pkgs/applications/window-managers/cosmic/comp/default.nix
@@ -1,4 +1,4 @@
-{ lib, rustPlatform, fetchFromGitHub, makeBinaryWrapper, pkg-config
+{ lib, stdenv, rust, rustPlatform, fetchFromGitHub, makeBinaryWrapper, pkg-config
 , libinput, libglvnd, libxkbcommon, mesa, seatd, udev, wayland, xorg
 , unstableGitUpdater
 }:
@@ -37,7 +37,7 @@ rustPlatform.buildRustPackage {
   # Force linking to libEGL, which is always dlopen()ed, and to
   # libwayland-client, which is always dlopen()ed except by the
   # obscure winit backend.
-  RUSTFLAGS = map (a: "-C link-arg=${a}") [
+  "CARGO_TARGET_${rust.lib.toRustTargetForUseInEnvVars stdenv.hostPlatform}_RUSTFLAGS" = map (a: "-C link-arg=${a}") [
     "-Wl,--push-state,--no-as-needed"
     "-lEGL"
     "-lwayland-client"
diff --git a/pkgs/applications/window-managers/cosmic/panel/default.nix b/pkgs/applications/window-managers/cosmic/panel/default.nix
index 8743a95551114..fab3f55eaecaa 100644
--- a/pkgs/applications/window-managers/cosmic/panel/default.nix
+++ b/pkgs/applications/window-managers/cosmic/panel/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, cargo, just, pkg-config, rustPlatform
+{ lib, stdenv, fetchFromGitHub, rust, cargo, just, pkg-config, rustPlatform
 , libglvnd, libxkbcommon, wayland
 , unstableGitUpdater
 }:
@@ -33,7 +33,7 @@ stdenv.mkDerivation {
   justFlags = [ "--set" "prefix" (placeholder "out") ];
 
   # Force linking to libEGL, which is always dlopen()ed.
-  RUSTFLAGS = map (a: "-C link-arg=${a}") [
+  "CARGO_TARGET_${rust.lib.toRustTargetForUseInEnvVars stdenv.hostPlatform}_RUSTFLAGS" = map (a: "-C link-arg=${a}") [
     "-Wl,--push-state,--no-as-needed"
     "-lEGL"
     "-Wl,--pop-state"
