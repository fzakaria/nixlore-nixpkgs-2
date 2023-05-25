From: "rewine" <lhongxu@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deepin.deepin-music: 6.2.21 -> 6.2.27
Date: Thu, 25 May 2023 15:53:27 +0000
Message-ID: <234014.patch.d686a78fd385@nixpkgs.nixlore.dev>
In-Reply-To: <234014@nixpkgs.nixlore.dev>
References: <234014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234014/commits/d686a78fd3854bf4385657097df81bccc3661d56
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/deepin/apps/deepin-music/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/desktops/deepin/apps/deepin-music/default.nix b/pkgs/desktops/deepin/apps/deepin-music/default.nix
index 6ac8a91b8e9f..ecd7fde5944d 100644
--- a/pkgs/desktops/deepin/apps/deepin-music/default.nix
+++ b/pkgs/desktops/deepin/apps/deepin-music/default.nix
@@ -16,6 +16,7 @@
 , kcodecs
 , ffmpeg
 , libvlc
+, libpulseaudio
 , libcue
 , taglib
 , gsettings-qt
@@ -27,21 +28,18 @@
 
 stdenv.mkDerivation rec {
   pname = "deepin-music";
-  version = "6.2.21";
+  version = "6.2.27";
 
   src = fetchFromGitHub {
     owner = "linuxdeepin";
     repo = pname;
     rev = version;
-    sha256 = "sha256-sN611COCWy1gF/BZZqZ154uYuRo9HsbJw2wXe9OJ+iQ=";
+    sha256 = "sha256-0adAAQe9WG1G+JcxD4ypYyYE4MrRijfuj/VBno2WsLk=";
   };
 
   postPatch = ''
     substituteInPlace src/music-player/CMakeLists.txt \
-      --replace "/usr/include/vlc" "${libvlc}/include/vlc" \
-      --replace "/usr/share" "$out/share"
-    substituteInPlace src/libmusic-plugin/CMakeLists.txt \
-      --replace "/usr/lib/deepin-aiassistant" "$out/lib/deepin-aiassistant"
+      --replace "/usr/include/vlc" "${libvlc}/include/vlc"
     substituteInPlace src/music-player/data/deepin-music.desktop \
       --replace "/usr/bin/deepin-music" "$out/bin/deepin-music"
   '';
@@ -65,6 +63,7 @@ stdenv.mkDerivation rec {
     kcodecs
     ffmpeg
     libvlc
+    libpulseaudio
     libcue
     taglib
     gsettings-qt
