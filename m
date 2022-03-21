From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipewire: wrap pipewire-pulse with pulseaudio
Date: Mon, 21 Mar 2022 15:19:35 +0000
Message-ID: <165125.patch.5c14743a3cbe@nixpkgs.nixlore.dev>
In-Reply-To: <165125@nixpkgs.nixlore.dev>
References: <165125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165125/commits/5c14743a3cbeb6dffb37333b71fafc6b0a6b35da
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It attempts to call pactl
---
 pkgs/development/libraries/pipewire/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
index d37e0a050866..25b2d2263e63 100644
--- a/pkgs/development/libraries/pipewire/default.nix
+++ b/pkgs/development/libraries/pipewire/default.nix
@@ -5,6 +5,7 @@
 , fetchpatch
 , removeReferencesTo
 , python3
+, makeWrapper
 , meson
 , ninja
 , systemd
@@ -51,6 +52,7 @@
 , hsphfpdSupport ? true
 , pulseTunnelSupport ? true
 , libpulseaudio
+, pulseaudio
 , zeroconfSupport ? true
 , avahi
 , raopSupport ? true
@@ -108,6 +110,7 @@ let
       docutils
       doxygen
       graphviz
+      makeWrapper
       meson
       ninja
       pkg-config
@@ -199,6 +202,9 @@ let
       moveToOutput "bin/pipewire-pulse" "$pulse"
 
       moveToOutput "bin/pw-jack" "$jack"
+
+      wrapProgram $pulse/bin/pipewire-pulse \
+        --suffix PATH : ${lib.makeBinPath [ pulseaudio ]}
     '';
 
     passthru = {
