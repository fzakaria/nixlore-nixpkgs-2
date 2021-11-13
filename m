From: "matyklug18" <klugmathias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] processing: 3 -> 4
Date: Sat, 13 Nov 2021 18:19:04 +0000
Message-ID: <145778.patch.2bfce4781795@nixpkgs.nixlore.dev>
In-Reply-To: <145778@nixpkgs.nixlore.dev>
References: <145778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145778/commits/2bfce47817952d5085499bfa0cb68bfa39f67b18
X-GitHub-Login: matyklug18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/processing/default.nix           | 106 ++++++++++--------
 pkgs/top-level/all-packages.nix               |   4 +-
 2 files changed, 60 insertions(+), 50 deletions(-)

diff --git a/pkgs/applications/graphics/processing/default.nix b/pkgs/applications/graphics/processing/default.nix
index 2e61e40b01fe..bd9251db62d8 100644
--- a/pkgs/applications/graphics/processing/default.nix
+++ b/pkgs/applications/graphics/processing/default.nix
@@ -1,73 +1,85 @@
-{ lib, stdenv, fetchFromGitHub, fetchpatch, fetchurl, xmlstarlet, makeWrapper, ant, jdk, rsync, javaPackages, libXxf86vm, gsettings-desktop-schemas }:
+{ lib, stdenv, fetchFromGitHub, fetchurl, ant, unzip, makeWrapper, jdk11, javaPackages, rsync, ffmpeg, batik, gsettings-desktop-schemas, xorg, wrapGAppsHook }:
+let
+  vaqua = fetchurl {
+    name = "VAqua9.jar";
+    url = "https://violetlib.org/release/vaqua/9/VAqua9.jar";
+    sha256 = "cd0b82df8e7434c902ec873364bf3e9a3e6bef8b59cbf42433130d71bf1a779c";
+  };
+
+  jna = fetchurl {
+    name = "jna-5.8.0.zip";
+    url = "https://github.com/java-native-access/jna/archive/5.8.0.zip";
+    sha256 = "7cRkkxyo2Ld19Nif8oWceITt7dYMUnQlrs0R5e0AmPE=";
+  };
+
+  gluon = fetchurl {
+    name = "javafx-16-sdk-linux.zip";
+    url = "https://gluonhq.com/download/javafx-16-sdk-linux";
+    sha256 = "W9Q5LQ0tak3cEr7fjZEtSvF/hiLwVg2+AoH1bE+e0Uw=";
+  };
 
+in
 stdenv.mkDerivation rec {
   pname = "processing";
-  version = "3.5.4";
+  version = "1276-4.0b1";
 
   src = fetchFromGitHub {
     owner = "processing";
-    repo = "processing";
-    rev = "processing-0270-${version}";
-    sha256 = "0cvv8jda9y8qnfcsziasyv3w7h3w22q78ihr23cm4an63ghxci58";
+    repo = "processing4";
+    rev = "processing-${version}";
+    sha256 = "9AUHT8lEkYQ+TcpHJ7D24QZf6DjTPmthd/oVg/+Pt2Q=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "oraclejdk-8u281-compat.patch";
-      url = "https://github.com/processing/processing/commit/7e176876173c93e3a00a922e7ae37951366d1761.patch";
-      sha256 = "g+zwpoIVgw7Sp6QWW3vyPZ/fKHk+o/YCY6xnrX8IGKo=";
-    })
-  ];
+  nativeBuildInputs = [ ant unzip makeWrapper wrapGAppsHook ];
+  buildInputs = [ jdk11 javaPackages.jogl_2_3_2 ant rsync ffmpeg batik ];
 
-  nativeBuildInputs = [ ant rsync makeWrapper ];
-  buildInputs = [ jdk ];
+  dontWrapGApps = true;
 
   buildPhase = ''
-    # use compiled jogl to avoid patchelf'ing .so files inside jars
-    rm core/library/*.jar
-    cp ${javaPackages.jogl_2_3_2}/share/java/*.jar core/library/
-
-    # do not download a file during build
-    ${xmlstarlet}/bin/xmlstarlet ed --inplace -P -d '//get[@src="http://download.processing.org/reference.zip"]' build/build.xml
-    install -D -m0444 ${fetchurl {
-                          # Use archive.org link for reproducibility until the following issue is fixed:
-                          # https://github.com/processing/processing/issues/5711
-                          url = "https://web.archive.org/web/20200406132357/https://download.processing.org/reference.zip";
-                          sha256 = "093hc7kc9wfxqgf5dzfmfp68pbsy8x647cj0a25vgjm1swi61zbi";
-                        }
-                       } ./java/reference.zip
-
-    # suppress "Not fond of this Java VM" message box
-    substituteInPlace app/src/processing/app/platform/LinuxPlatform.java \
-      --replace 'Messages.showWarning' 'if (false) Messages.showWarning'
-
-    ( cd build
-      substituteInPlace build.xml --replace "jre-download," ""  # do not download jre1.8.0_144
-      mkdir -p linux/jre1.8.0_144                               # fake dir to avoid error
-      ant build )
+    echo "tarring jdk"
+    tar --checkpoint=10000 -czf build/linux/jdk-11.0.12.tgz ${jdk11}
+    cp ${ant}/lib/ant/lib/{ant.jar,ant-launcher.jar} app/lib/
+    mkdir -p core/library
+    ln -s ${javaPackages.jogl_2_3_2}/share/java/* core/library/
+    cp ${vaqua} app/lib/VAqua9.jar
+    unzip -qo ${jna} -d app/lib/
+    mv app/lib/{jna-5.8.0/dist/jna.jar,}
+    mv app/lib/{jna-5.8.0/dist/jna-platform.jar,}
+    GLUON="java/libraries/javafx/library"
+    mkdir -p $GLUON/linux64/modules/
+    mkdir -p $GLUON/macosx/modules/
+    unzip -qo ${gluon} -d $GLUON/
+    cp $GLUON/javafx-sdk-16/lib/*.jar $GLUON/macosx/modules/
+    cp $GLUON/javafx-sdk-16/lib/*.so $GLUON/linux64/
+    cp -r ${batik}/* java/libraries/svg/library/
+    cp java/libraries/svg/library/{lib/,}batik-all-1.14.jar
+    echo "tarring ffmpeg"
+    tar --checkpoint=10000 -czf build/shared/tools/MovieMaker/ffmpeg-4.4.gz ${ffmpeg}
+    sed -i 's/depends="download-javafx"//g' java/libraries/javafx/build.xml
+    sed -i '888,889d' java/libraries/javafx/src/processing/javafx/PSurfaceFX.java
+    cd build
+    ant build
+    cd ..
   '';
 
   installPhase = ''
     mkdir $out
-    cp -dpR build/linux/work $out/${pname}
-
+    cp -dpr build/linux/work $out/${pname}
     rmdir $out/${pname}/java
-    ln -s ${jdk} $out/${pname}/java
-
+    ln -s ${jdk11} $out/${pname}/java
     makeWrapper $out/${pname}/processing      $out/bin/processing \
-        --prefix XDG_DATA_DIRS : ${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name} \
-        --prefix _JAVA_OPTIONS " " -Dawt.useSystemAAFontSettings=lcd \
-        --prefix LD_LIBRARY_PATH : ${libXxf86vm}/lib
+      ''${gappsWrapperArgs[@]} \
+      --prefix _JAVA_OPTIONS " " -Dawt.useSystemAAFontSettings=lcd
     makeWrapper $out/${pname}/processing-java $out/bin/processing-java \
-        --prefix XDG_DATA_DIRS : ${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name} \
-        --prefix _JAVA_OPTIONS " " -Dawt.useSystemAAFontSettings=lcd \
-        --prefix LD_LIBRARY_PATH : ${libXxf86vm}/lib
+      ''${gappsWrapperArgs[@]} \
+      --prefix _JAVA_OPTIONS " " -Dawt.useSystemAAFontSettings=lcd
   '';
 
   meta = with lib; {
     description = "A language and IDE for electronic arts";
     homepage = "https://processing.org";
-    license = licenses.gpl2Plus;
+    license = with licenses; [ gpl2Only lgpl21Only ];
     platforms = platforms.linux;
+    maintainers = with maintainers; [ matyklug ];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f2d1001077b2..b3608356124c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27526,9 +27526,7 @@ with pkgs;
 
   premid = callPackage ../applications/misc/premid { };
 
-  processing = callPackage ../applications/graphics/processing {
-    jdk = oraclejdk8;
-  };
+  processing = callPackage ../applications/graphics/processing { };
 
   # perhaps there are better apps for this task? It's how I had configured my preivous system.
   # And I don't want to rewrite all rules
