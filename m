From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] cosmic-applets: add missing util-linux nativeBuildInput
Date: Sat, 26 Aug 2023 08:58:07 +0000
Message-ID: <251555.patch.27035997330a@nixpkgs.nixlore.dev>
In-Reply-To: <251555@nixpkgs.nixlore.dev>
References: <251555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251555/commits/27035997330ac2a819d05239d28102316243a473
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/cosmic/applets/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/cosmic/applets/default.nix b/pkgs/applications/window-managers/cosmic/applets/default.nix
index 3ed9c569182ab..9b7f627fba482 100644
--- a/pkgs/applications/window-managers/cosmic/applets/default.nix
+++ b/pkgs/applications/window-managers/cosmic/applets/default.nix
@@ -1,6 +1,7 @@
 { lib, stdenv, fetchFromGitHub, cargo, just, pkg-config, rustPlatform
 , dbus, glib, libxkbcommon, pulseaudio, wayland
 , unstableGitUpdater
+, util-linux
 }:
 
 stdenv.mkDerivation {
@@ -34,7 +35,7 @@ stdenv.mkDerivation {
     substituteInPlace justfile --replace '#!/usr/bin/env' "#!$(command -v env)"
   '';
 
-  nativeBuildInputs = [ cargo just pkg-config rustPlatform.cargoSetupHook ];
+  nativeBuildInputs = [ cargo just pkg-config rustPlatform.cargoSetupHook util-linux ];
   buildInputs = [ dbus glib libxkbcommon pulseaudio wayland ];
 
   justFlags = [ "--set" "prefix" (placeholder "out") ];
