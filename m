From: "Lucas Eduardo" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] trying to undo the mess
Date: Tue, 12 Jan 2021 22:42:16 +0000
Message-ID: <109235.patch.8c9320bfbe5e@nixpkgs.nixlore.dev>
In-Reply-To: <109235@nixpkgs.nixlore.dev>
References: <109235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109235/commits/8c9320bfbe5eba9770072fe6ff89e3293a61e9f8
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: GitHub <noreply@github.com>
---
 pkgs/applications/video/vlc/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/video/vlc/default.nix b/pkgs/applications/video/vlc/default.nix
index 460b69aee3f4..99e680be9b37 100644
--- a/pkgs/applications/video/vlc/default.nix
+++ b/pkgs/applications/video/vlc/default.nix
@@ -9,7 +9,7 @@
 , libass, libva, libdvbpsi, libdc1394, libraw1394, libopus
 , libvdpau, libsamplerate, live555, fluidsynth, wayland, wayland-protocols
 , onlyLibVLC ? false
-, withQt5 ? true, qtbase, qtsvg, qtx11extras, wrapQtAppsHook
+, withQt5 ? true, qtbase ? null, qtsvg ? null, qtx11extras ? null, wrapQtAppsHook ? null
 , jackSupport ? false
 , skins2Support ? true, freetype
 , removeReferencesTo
@@ -22,6 +22,8 @@
 
 with stdenv.lib;
 
+assert (withQt5 -> qtbase != null && qtsvg != null && qtx11extras != null && wrapQtAppsHook != null);
+
 stdenv.mkDerivation rec {
   pname = "${optionalString onlyLibVLC "lib"}vlc";
   version = "3.0.11.1";
