From: "takov751" <40316768+takov751@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] obs-studio-plugins.obs-scale-to-sound: init at 1.2.2
Date: Sat, 29 Apr 2023 04:19:38 +0000
Message-ID: <228841.patch.1017f4eb2768@nixpkgs.nixlore.dev>
In-Reply-To: <228841@nixpkgs.nixlore.dev>
References: <228841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228841/commits/1017f4eb2768c4c5c199a424bcec5075fa967be3
X-GitHub-Login: takov751
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../obs-studio/plugins/obs-scale-to-sound.nix   | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-scale-to-sound.nix b/pkgs/applications/video/obs-studio/plugins/obs-scale-to-sound.nix
index c5424b439a57..bc44e394fda5 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-scale-to-sound.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-scale-to-sound.nix
@@ -4,10 +4,15 @@
 , cmake
 , qtbase
 , xorg
+, curl
+, procps
 , libxkbcommon
 , libxkbfile
 , obs-studio
 , pkg-config
+, opencv
+, websocketpp
+, asio
 }:
 
 stdenv.mkDerivation rec {
@@ -25,15 +30,15 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     obs-studio qtbase xorg.libX11 xorg.libXau xorg.libXdmcp xorg.libXtst xorg.libXext
-    xorg.libXi xorg.libXt xorg.libXinerama libxkbcommon libxkbfile
+    xorg.libXi xorg.libXt xorg.libXinerama xorg.libXScrnSaver procps curl opencv websocketpp asio libxkbcommon libxkbfile
   ];
   dontWrapQtApps = true;
 
-  #postInstall = ''
-  #  mkdir $out/lib $out/share
-  #  mv $out/obs-plugins/64bit $out/lib/obs-plugins
-  #  mv $out/data $out/share/obs
-  #'';
+  postInstall = ''
+    mkdir $out/lib $out/share
+    mv $out/obs-plugins/64bit $out/lib/obs-plugins
+    mv $out/data $out/share/obs
+  '';
 
   meta = {
     description = "A plugin for OBS Studio that adds a filter which makes a source scale based on the audio levels of any audio source you choose";
