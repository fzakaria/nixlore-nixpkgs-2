From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] cosmic-comp: remove rustPlatform.cargoSetupHook
Date: Sat, 26 Aug 2023 08:58:09 +0000
Message-ID: <251555.patch.74fffb62fc59@nixpkgs.nixlore.dev>
In-Reply-To: <251555@nixpkgs.nixlore.dev>
References: <251555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251555/commits/74fffb62fc5920acadded2a917eab99b6a5f3747
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/cosmic/applets/default.nix | 2 +-
 pkgs/applications/window-managers/cosmic/panel/default.nix   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/window-managers/cosmic/applets/default.nix b/pkgs/applications/window-managers/cosmic/applets/default.nix
index cb52224a67842..6c0d2a04461d0 100644
--- a/pkgs/applications/window-managers/cosmic/applets/default.nix
+++ b/pkgs/applications/window-managers/cosmic/applets/default.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation {
     substituteInPlace justfile --replace '#!/usr/bin/env' "#!$(command -v env)"
   '';
 
-  nativeBuildInputs = [ cargo just pkg-config rustPlatform.cargoSetupHook util-linux ];
+  nativeBuildInputs = [ cargo just pkg-config util-linux ];
   buildInputs = [ dbus glib libxkbcommon pulseaudio wayland ];
 
   justFlags = [ "--set" "prefix" (placeholder "out") ];
diff --git a/pkgs/applications/window-managers/cosmic/panel/default.nix b/pkgs/applications/window-managers/cosmic/panel/default.nix
index fab3f55eaecaa..a102504ee1393 100644
--- a/pkgs/applications/window-managers/cosmic/panel/default.nix
+++ b/pkgs/applications/window-managers/cosmic/panel/default.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation {
     };
   };
 
-  nativeBuildInputs = [ cargo just pkg-config rustPlatform.cargoSetupHook ];
+  nativeBuildInputs = [ cargo just pkg-config ];
   buildInputs = [ libglvnd libxkbcommon wayland ];
 
   justFlags = [ "--set" "prefix" (placeholder "out") ];
