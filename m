From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shotcut: 21.09.20 -> 22.12.21
Date: Fri, 03 Mar 2023 20:11:23 +0000
Message-ID: <219398.patch.6c3dbb326eef@nixpkgs.nixlore.dev>
In-Reply-To: <219398@nixpkgs.nixlore.dev>
References: <219398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219398/commits/6c3dbb326eeff83b11d7cb353c3cead30820e373
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/shotcut/default.nix | 26 +++++++++------------
 1 file changed, 11 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/video/shotcut/default.nix b/pkgs/applications/video/shotcut/default.nix
index 5abc6c47a134..b0aa9b76ac36 100644
--- a/pkgs/applications/video/shotcut/default.nix
+++ b/pkgs/applications/video/shotcut/default.nix
@@ -14,26 +14,29 @@
 , qtwebsockets
 , qtquickcontrols2
 , qtgraphicaleffects
-, qmake
+, cmake
+, libsForQt5
 , qttools
 , gitUpdater
+, fftw
 }:
 
 assert lib.versionAtLeast mlt.version "6.24.0";
 
 mkDerivation rec {
   pname = "shotcut";
-  version = "21.09.20";
+  version = "22.12.21";
 
   src = fetchFromGitHub {
     owner = "mltframework";
     repo = "shotcut";
     rev = "v${version}";
-    sha256 = "1y46n5gmlayfl46l0vhg5g5dbbc0sg909mxb68sia0clkaas8xrh";
+    sha256 = "sha256-bUwKBWEtAzVSR5/ry24q8SMVnnMsRJEP+HbPrLm3kME=";
   };
 
-  nativeBuildInputs = [ pkg-config qmake ];
+  nativeBuildInputs = [ pkg-config cmake ];
   buildInputs = [
+    libsForQt5.qt5.qttools
     SDL2
     frei0r
     ladspaPlugins
@@ -45,14 +48,12 @@ mkDerivation rec {
     qtwebsockets
     qtquickcontrols2
     qtgraphicaleffects
+    fftw
   ];
 
-  env.NIX_CFLAGS_COMPILE = "-I${mlt.dev}/include/mlt++ -I${mlt.dev}/include/mlt";
-  qmakeFlags = [
-    "QMAKE_LRELEASE=${lib.getDev qttools}/bin/lrelease"
-    "SHOTCUT_VERSION=${version}"
-    "DEFINES+=SHOTCUT_NOUPGRADE"
-  ];
+  env.NIX_CFLAGS_COMPILE = "-DSHOTCUT_NOUPGRADE=1";
+
+  cmakeFlags = [ "-DSHOTCUT_VERSION=${version}" ];
 
   prePatch = ''
     sed 's_shotcutPath, "melt[^"]*"_"${mlt}/bin/melt"_' -i src/jobs/meltjob.cpp
@@ -69,11 +70,6 @@ mkDerivation rec {
     "--prefix PATH : ${mlt}/bin"
   ];
 
-  postInstall = ''
-    mkdir -p $out/share/shotcut
-    cp -r src/qml $out/share/shotcut/
-  '';
-
   passthru.updateScript = gitUpdater {
     rev-prefix = "v";
   };
