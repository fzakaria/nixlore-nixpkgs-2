From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] espeak-ng: mark broken if cross, omit from chromium
Date: Fri, 07 Apr 2023 07:23:38 +0000
Message-ID: <225113.patch.79e5d372542c@nixpkgs.nixlore.dev>
In-Reply-To: <225113@nixpkgs.nixlore.dev>
References: <225113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225113/commits/79e5d372542c6e1f1e2ecfeca21d73246c8d5fe6
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/espeak-ng/default.nix             | 1 +
 pkgs/applications/networking/browsers/chromium/common.nix | 4 +++-
 pkgs/development/libraries/speechd/default.nix            | 2 +-
 3 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/espeak-ng/default.nix b/pkgs/applications/audio/espeak-ng/default.nix
index 5b558a419d1f..2d544d711f18 100644
--- a/pkgs/applications/audio/espeak-ng/default.nix
+++ b/pkgs/applications/audio/espeak-ng/default.nix
@@ -66,5 +66,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ aske ];
     platforms = platforms.all;
+    broken = stdenv.hostPlatform != stdenv.buildPlatform;
   };
 }
diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index e6dcf83e3f3e..a839ccc5eb45 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -29,7 +29,9 @@
 , glib, gtk3, dbus-glib
 , libXScrnSaver, libXcursor, libXtst, libxshmfence, libGLU, libGL
 , mesa
-, pciutils, protobuf, speechd, libXdamage, at-spi2-core
+, pciutils, protobuf
+, speechSupport ? true, speechd
+, libXdamage, at-spi2-core
 , pipewire
 , libva
 , libdrm, wayland, libxkbcommon # Ozone
diff --git a/pkgs/development/libraries/speechd/default.nix b/pkgs/development/libraries/speechd/default.nix
index 962d056ce7dd..230a4c365b1b 100644
--- a/pkgs/development/libraries/speechd/default.nix
+++ b/pkgs/development/libraries/speechd/default.nix
@@ -18,7 +18,7 @@
 , withAlsa ? false, alsa-lib
 , withOss ? false
 , withFlite ? true, flite
-, withEspeak ? true, espeak, sonic, pcaudiolib
+, withEspeak ? !espeak.meta.broken, espeak, sonic, pcaudiolib
 , mbrola
 , withPico ? true, svox
 }:
