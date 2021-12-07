From: =?utf-8?q?Samuel_Gr=C3=A4fenstein?= <git@samuelgrf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pcsx2: build with wayland support
Date: Tue, 07 Dec 2021 22:15:47 +0000
Message-ID: <149464.patch.2a6ca38ce0ce@nixpkgs.nixlore.dev>
In-Reply-To: <149464@nixpkgs.nixlore.dev>
References: <149464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149464/commits/2a6ca38ce0cebe32bb4f7bcfb0a48c9314708bb2
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2dd0edd99ac9220c4ad82e3e87a24ae354877704)
---
 pkgs/misc/emulators/pcsx2/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/misc/emulators/pcsx2/default.nix b/pkgs/misc/emulators/pcsx2/default.nix
index a71ae784c18c..2e22e7d9053a 100644
--- a/pkgs/misc/emulators/pcsx2/default.nix
+++ b/pkgs/misc/emulators/pcsx2/default.nix
@@ -23,6 +23,7 @@
 , wrapGAppsHook
 , wxGTK
 , zlib
+, wayland
 }:
 
 stdenv.mkDerivation rec {
@@ -41,6 +42,7 @@ stdenv.mkDerivation rec {
     "-DDISABLE_ADVANCE_SIMD=TRUE"
     "-DDISABLE_PCSX2_WRAPPER=TRUE"
     "-DPACKAGE_MODE=TRUE"
+    "-DWAYLAND_API=TRUE"
     "-DXDG_STD=TRUE"
   ];
 
@@ -63,6 +65,7 @@ stdenv.mkDerivation rec {
     SDL2
     soundtouch
     udev
+    wayland
     wxGTK
     zlib
   ];
