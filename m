From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plex-media-player: 2.58.0.1076-38e019da -> 2.58.1-ae73e074
Date: Thu, 10 Jun 2021 20:59:46 +0000
Message-ID: <126541.patch.c1d89222d860@nixpkgs.nixlore.dev>
In-Reply-To: <126541@nixpkgs.nixlore.dev>
References: <126541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126541/commits/c1d89222d860b23ac6ee44f2c169ceb339e16b5e
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/plex-media-player/default.nix       | 34 ++++++++++++++-----
 1 file changed, 26 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/video/plex-media-player/default.nix b/pkgs/applications/video/plex-media-player/default.nix
index e7a735f167c8..13f1fdb5cdd8 100644
--- a/pkgs/applications/video/plex-media-player/default.nix
+++ b/pkgs/applications/video/plex-media-player/default.nix
@@ -11,19 +11,33 @@ let
   depSrcs = import ./deps.nix { inherit fetchurl; };
 in mkDerivation rec {
   pname = "plex-media-player";
-  version = "2.58.0.1076";
-  vsnHash = "38e019da";
+  version = "2.58.1";
+  vsnHash = "ae73e074";
 
   src = fetchFromGitHub {
     owner = "plexinc";
     repo = "plex-media-player";
     rev = "v${version}-${vsnHash}";
-    sha256 = "XFwcSHn9wG30bDMGFITBmhp6/VI1RLmxMxFFxjntTmw=";
+    sha256 = "sha256-TTbflbdCxjEKJ7e92RQr5gnW+DpliGswWHSBVm5zQOA=";
   };
 
-  nativeBuildInputs = [ pkg-config cmake python3 ];
-  buildInputs = [ libX11 libXrandr qtbase qtwebchannel qtwebengine qtx11extras
-                  libvdpau SDL2 mpv libGL ];
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    python3
+  ];
+  buildInputs = [
+    libGL
+    libvdpau
+    libX11
+    libXrandr
+    mpv
+    qtbase
+    qtwebchannel
+    qtwebengine
+    qtx11extras
+    SDL2
+  ];
 
   preConfigure = with depSrcs; ''
     mkdir -p build/dependencies
@@ -34,14 +48,18 @@ in mkDerivation rec {
     ln -s ${webClientTv} build/dependencies/web-client-tv-${webClientTvBuildId}.tar.xz
   '';
 
-  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=RelWithDebInfo" "-DQTROOT=${qtbase}" ];
+  cmakeFlags = [
+    "-DCMAKE_BUILD_TYPE=RelWithDebInfo"
+    "-DQTROOT=${qtbase}"
+  ];
 
   passthru.updateScript = ./update.sh;
 
   meta = with lib; {
     description = "Streaming media player for Plex";
+    downloadPage = "https://github.com/plexinc/plex-media-player/";
+    homepage = "https://plex.tv";
     license = licenses.gpl2;
     maintainers = with maintainers; [ ];
-    homepage = "https://plex.tv";
   };
 }
