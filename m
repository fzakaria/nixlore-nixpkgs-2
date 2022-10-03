From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6.qtmultimedia: add qtquick3d, ffmpeg and libva to buildInputs
Date: Mon, 03 Oct 2022 05:31:49 +0000
Message-ID: <194167.patch.7c014bd92b1a@nixpkgs.nixlore.dev>
In-Reply-To: <194167@nixpkgs.nixlore.dev>
References: <194167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194167/commits/7c014bd92b1aff9995aa9f6d278e3434f9cb40b0
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/modules/qtmultimedia.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtmultimedia.nix b/pkgs/development/libraries/qt-6/modules/qtmultimedia.nix
index bfd33cadf395..3693f4e66b38 100644
--- a/pkgs/development/libraries/qt-6/modules/qtmultimedia.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtmultimedia.nix
@@ -3,10 +3,12 @@
 , stdenv
 , qtbase
 , qtdeclarative
+, qtquick3d
 , qtshadertools
 , qtsvg
 , pkg-config
 , alsa-lib
+, ffmpeg
 , gstreamer
 , gst-plugins-base
 , gst-plugins-good
@@ -17,12 +19,13 @@
 , elfutils
 , libunwind
 , orc
+, libva
 }:
 
 qtModule {
   pname = "qtmultimedia";
-  qtInputs = [ qtbase qtdeclarative qtsvg qtshadertools ];
+  qtInputs = [ qtbase qtdeclarative qtquick3d qtsvg qtshadertools ];
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ libpulseaudio elfutils libunwind alsa-lib wayland orc ];
+  buildInputs = [ ffmpeg libpulseaudio elfutils libunwind alsa-lib wayland orc libva ];
   propagatedBuildInputs = [ gstreamer gst-plugins-base gst-plugins-good gst-libav gst-vaapi ];
 }
