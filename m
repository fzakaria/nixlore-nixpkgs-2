From: =?utf-8?q?Rafael_Gir=C3=A3o?= <rafael.s.girao@tecnico.ulisboa.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add swayfx-wrapped
Date: Fri, 26 May 2023 16:04:54 +0000
Message-ID: <234243.patch.29f0a3a5afa4@nixpkgs.nixlore.dev>
In-Reply-To: <234243@nixpkgs.nixlore.dev>
References: <234243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234243/commits/29f0a3a5afa4afb4fe1f0fd41459e3b5a6bd506c
X-GitHub-Login: rafaelsgirao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/sway/fx.nix | 16 ++++++++++++++--
 pkgs/top-level/all-packages.nix               |  3 ++-
 2 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/window-managers/sway/fx.nix b/pkgs/applications/window-managers/sway/fx.nix
index c77273c13a37..d2fc44f5807b 100644
--- a/pkgs/applications/window-managers/sway/fx.nix
+++ b/pkgs/applications/window-managers/sway/fx.nix
@@ -1,9 +1,21 @@
-{ fetchFromGitHub, lib, sway-unwrapped }:
-
+{ lib
+, stdenv
+, fetchFromGitHub
+, sway-unwrapped
+, # Used by the NixOS module:
+  isNixOS ? false
+, enableXWayland ? true
+, systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd
+, systemd
+, dbusSupport ? true
+, trayEnabled ? systemdSupport && dbusSupport
+,
+}:
 sway-unwrapped.overrideAttrs (oldAttrs: rec {
   pname = "swayfx";
   version = "0.3";
 
+  inherit isNixOS enableXWayland systemdSupport dbusSupport trayEnabled;
   src = fetchFromGitHub {
     owner = "WillPower3309";
     repo = "swayfx";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c849edfe4cfb..ca9d09fb2249 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31456,7 +31456,8 @@ with pkgs;
 
   swaycons = callPackage ../applications/window-managers/sway/swaycons.nix { };
 
-  swayfx = callPackage ../applications/window-managers/sway/fx.nix { };
+  swayfx-unwrapped = callPackage ../applications/window-managers/sway/fx.nix { };
+  swayfx = callPackage ../applications/window-managers/sway/wrapper.nix { sway-unwrapped=swayfx-unwrapped; };
 
   swaylock-fancy = callPackage ../applications/window-managers/sway/lock-fancy.nix { };
 
