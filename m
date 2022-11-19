From: =?utf-8?q?Luk=C3=A1=C5=A1_Hr=C3=A1zk=C3=BD?= <lukkash@email.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shotcut: 21.09.20 -> 22.10.25
Date: Sat, 19 Nov 2022 13:13:51 +0000
Message-ID: <201905.patch.b5ebbc74651e@nixpkgs.nixlore.dev>
In-Reply-To: <201905@nixpkgs.nixlore.dev>
References: <201905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201905/commits/b5ebbc74651e8d8ff81dcd6de7823484fee03b37
X-GitHub-Login: lukash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/shotcut/default.nix | 38 +++++++++------------
 1 file changed, 17 insertions(+), 21 deletions(-)

diff --git a/pkgs/applications/video/shotcut/default.nix b/pkgs/applications/video/shotcut/default.nix
index e268b05094ed..378f5a4908fa 100644
--- a/pkgs/applications/video/shotcut/default.nix
+++ b/pkgs/applications/video/shotcut/default.nix
@@ -1,7 +1,9 @@
 { lib
+, cmake
 , fetchFromGitHub
 , mkDerivation
 , SDL2
+, fftw
 , frei0r
 , ladspaPlugins
 , gettext
@@ -14,65 +16,59 @@
 , qtwebsockets
 , qtquickcontrols2
 , qtgraphicaleffects
-, qmake
 , qttools
+, qttranslations
 , gitUpdater
+, wrapQtAppsHook
 }:
 
-assert lib.versionAtLeast mlt.version "6.24.0";
+assert lib.versionAtLeast mlt.version "7.6.0";
 
 mkDerivation rec {
   pname = "shotcut";
-  version = "21.09.20";
+  version = "22.10.25";
 
   src = fetchFromGitHub {
     owner = "mltframework";
     repo = "shotcut";
     rev = "v${version}";
-    sha256 = "1y46n5gmlayfl46l0vhg5g5dbbc0sg909mxb68sia0clkaas8xrh";
+    sha256 = "ldlKtOYIZcoRddYYT1YYRyn+EmqV/1w63b9WH1o6wYo=";
   };
 
-  nativeBuildInputs = [ pkg-config qmake ];
+  nativeBuildInputs = [ cmake pkg-config wrapQtAppsHook ];
   buildInputs = [
     SDL2
+    fftw
     frei0r
     ladspaPlugins
     gettext
     mlt
     qtbase
     qtmultimedia
+    qttranslations
     qtx11extras
     qtwebsockets
     qtquickcontrols2
     qtgraphicaleffects
   ];
 
-  NIX_CFLAGS_COMPILE = "-I${mlt.dev}/include/mlt++ -I${mlt.dev}/include/mlt";
-  qmakeFlags = [
-    "QMAKE_LRELEASE=${lib.getDev qttools}/bin/lrelease"
-    "SHOTCUT_VERSION=${version}"
-    "DEFINES+=SHOTCUT_NOUPGRADE"
-  ];
-
   prePatch = ''
-    sed 's_shotcutPath, "melt[^"]*"_"${mlt}/bin/melt"_' -i src/jobs/meltjob.cpp
+    sed 's_shotcutPath, "melt[^"]*"_"${mlt}/bin/melt"_' -i src/jobs/meltjob.cpp src/mltcontroller.cpp
     sed 's_shotcutPath, "ffmpeg"_"${mlt.ffmpeg}/bin/ffmpeg"_' -i src/jobs/ffmpegjob.cpp
-    sed 's_qApp->applicationDirPath(), "ffmpeg"_"${mlt.ffmpeg}/bin/ffmpeg"_' -i src/docks/encodedock.cpp
+    sed 's_qApp->applicationDirPath(), "ffmpeg"_"${mlt.ffmpeg}/bin/ffmpeg"_' -i src/docks/encodedock.cpp src/widgets/directshowvideowidget.cpp
+    sed 's_shotcutPath, "ffprobe"_"${mlt.ffmpeg}/bin/ffprobe"_' -i src/jobs/ffprobejob.cpp
     NICE=$(type -P nice)
     sed "s_/usr/bin/nice_''${NICE}_" -i src/jobs/meltjob.cpp src/jobs/ffmpegjob.cpp
   '';
 
   qtWrapperArgs = [
-    "--prefix FREI0R_PATH : ${frei0r}/lib/frei0r-1"
-    "--prefix LADSPA_PATH : ${ladspaPlugins}/lib/ladspa"
     "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ jack1 SDL2 ]}"
-    "--prefix PATH : ${mlt}/bin"
   ];
 
-  postInstall = ''
-    mkdir -p $out/share/shotcut
-    cp -r src/qml $out/share/shotcut/
-  '';
+  cmakeFlags = [
+    "-DSHOTCUT_VERSION=${version}"
+    "-DCMAKE_CXX_FLAGS=-DSHOTCUT_NOUPGRADE"
+  ];
 
   passthru.updateScript = gitUpdater {
     rev-prefix = "v";
