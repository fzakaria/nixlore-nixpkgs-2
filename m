From: "Alexander Nortung" <alex_nortung@live.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] indicator-sound-switcher: etc
Date: Thu, 25 Nov 2021 20:45:40 +0000
Message-ID: <147413.patch.bea5657702b7@nixpkgs.nixlore.dev>
In-Reply-To: <147413@nixpkgs.nixlore.dev>
References: <147413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147413/commits/bea5657702b7ab7fba6aaac1d518ed7ceb8bcfed
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using substituteInPlace instead of prefixing libpulseaudio to the LD_LIBRARY_PATH
---
 .../audio/indicator-sound-switcher/default.nix         | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/audio/indicator-sound-switcher/default.nix b/pkgs/applications/audio/indicator-sound-switcher/default.nix
index d7c4a16c531d..25d6bb0ae7de 100644
--- a/pkgs/applications/audio/indicator-sound-switcher/default.nix
+++ b/pkgs/applications/audio/indicator-sound-switcher/default.nix
@@ -23,6 +23,12 @@ python3Packages.buildPythonApplication rec {
     sha256 = "APU8Y0xUhRd9RbMSG9TD0TBvFLu/VlLGauf56z8gZDw=";
   };
 
+  postPatch = ''
+    ls -lah lib
+    substituteInPlace lib/indicator_sound_switcher/lib_pulseaudio.py \
+      --replace "CDLL('libpulse.so.0')" "CDLL('${libpulseaudio}/lib/libpulse.so')"
+  '';
+
   nativeBuildInputs = [
     gettext
     intltool
@@ -46,10 +52,6 @@ python3Packages.buildPythonApplication rec {
     keybinder3
   ];
 
-  makeWrapperArgs = [
-    "--prefix LD_LIBRARY_PATH : ${libpulseaudio}/lib"
-  ];
-
   meta = with lib; {
     description = "Sound input/output selector indicator for Linux";
     homepage = "https://yktoo.com/en/software/sound-switcher-indicator/";
