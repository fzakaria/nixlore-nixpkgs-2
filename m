From: "Cody P Schafer" <dev@codyps.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpv: enable rubberbandSupport even if not linux
Date: Tue, 20 Sep 2022 19:35:20 +0000
Message-ID: <192117.patch.3b9c1a03de96@nixpkgs.nixlore.dev>
In-Reply-To: <192117@nixpkgs.nixlore.dev>
References: <192117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192117/commits/3b9c1a03de9696868c7102ad02729f1b48cceceb
X-GitHub-Login: codyps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since ec405741495a8a27edd0a8b16cbbe090778cebc8, rubberband no longer
fails to build on darwin, so we can enable it in all cases.
---
 pkgs/applications/video/mpv/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
index 6a3bfe9fbfd9..72b8de44ada9 100644
--- a/pkgs/applications/video/mpv/default.nix
+++ b/pkgs/applications/video/mpv/default.nix
@@ -61,7 +61,7 @@
 , libpngSupport      ? true,           libpng
 , openalSupport      ? true,           openalSoft
 , pulseSupport       ? config.pulseaudio or stdenv.isLinux, libpulseaudio
-, rubberbandSupport  ? stdenv.isLinux, rubberband
+, rubberbandSupport  ? true,           rubberband
 , screenSaverSupport ? true,           libXScrnSaver
 , sdl2Support        ? true,           SDL2
 , sixelSupport       ? false,          libsixel
