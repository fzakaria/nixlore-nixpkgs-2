From: "yuu" <yuuyin@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] modelio: init at 5.1.0
Date: Sun, 09 Jan 2022 21:23:16 +0000
Message-ID: <154188.patch.7177a43baf88@nixpkgs.nixlore.dev>
In-Reply-To: <154188@nixpkgs.nixlore.dev>
References: <154188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154188/commits/7177a43baf88fa541500c4a79477535b85464429
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/engineering/modelio/default.nix   | 167 ++++++++++++++++++
 pkgs/development/java-modules/maven-fod.nix   |   7 +-
 .../libraries/java/swt/default.nix            |   4 +-
 pkgs/tools/misc/modelio/default.nix           | 148 ----------------
 pkgs/top-level/all-packages.nix               |  18 +-
 5 files changed, 185 insertions(+), 159 deletions(-)
 create mode 100644 pkgs/applications/science/engineering/modelio/default.nix
 delete mode 100644 pkgs/tools/misc/modelio/default.nix

diff --git a/pkgs/applications/science/engineering/modelio/default.nix b/pkgs/applications/science/engineering/modelio/default.nix
new file mode 100644
index 000000000000..da4fd4b78c7d
--- /dev/null
+++ b/pkgs/applications/science/engineering/modelio/default.nix
@@ -0,0 +1,167 @@
+{ lib
+, stdenv
+, javaPackages
+, fetchFromGitHub
+, fetchurl
+, fetchpatch
+, autoPatchelfHook
+, makeWrapper
+, eclipse-sdk
+, maven3
+, openjdk8
+, atk
+, cairo
+, freetype
+, gcc
+, glib
+, glibc
+# , gtk2
+, gtk
+, jre8
+, libXtst
+, perl
+, python
+, swt_jdk8
+, webkitgtk
+}:
+
+let
+  maven360 = maven3.overrideAttrs (oldAttrs: rec {
+    _pname = "maven";
+    pname = "apache-${_pname}";
+    majorVersion = "3";
+    version = "${majorVersion}.6.0";
+
+    src = fetchurl {
+      url = "https://archive.apache.org/dist/${_pname}/${_pname}-${majorVersion}/${version}/binaries/${pname}-${version}-bin.tar.gz";
+      sha256 = "0ds61yy6hs7jgmld64b65ss6kpn5cwb186hw3i4il7vaydm386va";
+    };
+
+    jdk = openjdk8;
+  });
+  maven = maven360;
+
+  swt-jdk8-gtk3 = swt_jdk8.overrideAttrs (oldAttrs: {
+    gtk = gtk;
+  });
+in (javaPackages.mavenfod.override {
+  inherit maven;
+}) rec {
+  pname = "modelio";
+  version1 = "5";
+  version2 = "1";
+  version3 = "0";
+  version12 = "${version1}.${version2}";
+  version = "${version12}.${version3}";
+
+  src = fetchFromGitHub {
+    owner = "modelioopensource";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-+9dJuP+MzUZdzyjdjzgWNa5AyCv2U0Pz6v8MkBta4Gk=";
+  };
+
+  mvnSha256 = "YyUuSH0RlRBAHToWSnrE7/5gM2hAj9ZhnVft5B4ZI0A=";
+  # mvnParameters = "";
+
+  patches = [
+    # Build fails because of
+    # missing directories declared in build.properties' bin.includes.
+    # bin.includes value(s) [*/] do not match any files.
+    # https://github.com/ModelioOpenSource/Modelio/issues/38
+    (fetchpatch {
+      name = "build-properties-remove-non-existent-directories-from-bin-includes.patch";
+      url = "https://github.com/yuuyins/Modelio/commit/04fdda793f8ef191ff11ae9f633e07c052fc28bc.patch";
+      sha256 = "sha256-S8KqfRtzf1fHi9gFyQiG3iHuhUxNyk0XcSqBnSCNsWs=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    eclipse-sdk
+    makeWrapper
+    maven
+    openjdk8
+  ];
+
+  buildInputs = [
+    atk # libatk
+    cairo # libcairo
+    freetype # libfreetype.so.6
+    gcc # stdc++ 6
+    glib # libglib2
+    glibc # libc6
+    # gtk2 # libgtk2
+    gtk # libgtk2
+    # java.lang.NoClassDefFoundError: javax/xml/bind/JAXBException javax/xml/bind/JAXBException
+    openjdk8 # java 8
+    libXtst # libxtst6
+    perl # plugins/.*.pl
+    python # modelio/{app,platform}/.*.py
+    # javascript # {{modelio/{app,platform}},{doc/plugins}}/.*.js
+    swt-jdk8-gtk3 #
+    webkitgtk # libwebkitgtk-1.0
+  ];
+
+  JAVA_HOME = openjdk8.home;
+  LANG = "C.UTF-8";
+  LC_ALL = "C.UTF-8";
+  # mvnParameters = "--errors --debug";
+
+  installPhase =
+    let
+      productTargetPath = "$NIX_BUILD_TOP/${src.name}/products/target/products/org.modelio.product";
+    in
+      if stdenv.hostPlatform.isLinux then ''
+    runHook preInstall
+
+    mkdir --parents $out/bin
+
+    cp -rv \
+      ${productTargetPath}/linux/gtk/x86_64/Modelio\ ${version12}/* \
+      $out/
+
+    makeWrapper $out/modelio $out/bin/modelio \
+      --prefix PATH : ${openjdk8}/bin \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath ([ gcc glib gtk swt-jdk8-gtk3 webkitgtk ])} \
+      --prefix SWT_GTK3 : 1 \
+      --prefix SWT_WEBKIT2 : 1 \
+      --prefix LIBOVERLAY_SCROLLBAR : 0 \
+      --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH" \
+      --prefix _JAVA_AWT_WM_NONREPARENTING : 1 \
+      --prefix _JAVA_OPTIONS : "-Dawt.useSystemAAFontSettings=on"
+
+    # install -D --mode=644 \
+    #   $NIX_BUILD_TOP/${src.name}/products/target/products/org.modelio.product/linux/gtk/x86_64/Modelio ${version12}/* \
+    #   --target-directory=$out/
+
+    # ln --symbolic $out/usr/lib/modelio-open-source${version}/modelio $out/bin/modelio
+    # ln --symbolic $out/usr/lib/modelio-open-source${version}/modelio.sh $out/bin/modelio.sh
+
+    # rm --recursive --force $out/usr/lib/modelio-open-source${version}/jre
+    # ln --symbolic ${jre8.home}/jre $out/usr/lib/modelio-open-source${version}/jre
+
+    runHook postInstall
+  '' else if stdenv.hostPlatform.isDarwin then ''
+    # $NIX_BUILD_TOP/${src.name}/products/target/products/org.modelio.product/macosx/cocoa/x86_64/Modelio ${version12}.app/
+  '' else if stdenv.hostPlatform.isWindows then ''
+    # $NIX_BUILD_TOP/${src.name}/products/target/products/org.modelio.product/win32/win32/x86_64/Modelio ${version12}/
+  '' else ''
+    #
+  '';
+
+  meta = with lib; {
+    description = "Free, extensible modeling environment for UML and BPMN";
+    homepage = "https://www.modelio.org/";
+    changelog = "https://github.com/ModelioOpenSource/Modelio/releases";
+    license = licenses.gpl3;
+    platforms = [
+      "x86_64-darwin"
+      "x86_64-linux"
+      "x86_64-windows"
+    ];
+    maintainers = with maintainers; [
+      yuu
+    ];
+  };
+}
diff --git a/pkgs/development/java-modules/maven-fod.nix b/pkgs/development/java-modules/maven-fod.nix
index ba6ec8ae9e0e..537149ea6a3f 100644
--- a/pkgs/development/java-modules/maven-fod.nix
+++ b/pkgs/development/java-modules/maven-fod.nix
@@ -20,14 +20,15 @@
 stdenv.mkDerivation (rec {
   fetchedMavenDeps = stdenv.mkDerivation ({
     name = "${pname}-${version}-maven-deps";
-    inherit src;
+
+    inherit src patches;
 
     buildInputs = [
       maven
     ];
 
     buildPhase = ''
-      mvn package -Dmaven.repo.local=$out/.m2 ${mvnParameters}
+      mvn clean package -Dmaven.repo.local=$out/.m2 ${mvnParameters}
     '';
 
     # keep only *.{pom,jar,sha1,nbm} and delete all ephemeral files with lastModified timestamps inside
@@ -49,7 +50,7 @@ stdenv.mkDerivation (rec {
     runHook preBuild
 
     mvnDeps=$(cp -dpR ${fetchedMavenDeps}/.m2 ./ && chmod +w -R .m2 && pwd)
-    mvn package --offline "-Dmaven.repo.local=$mvnDeps/.m2" ${mvnParameters}
+    mvn clean package --offline "-Dmaven.repo.local=$mvnDeps/.m2" ${mvnParameters}
 
     runHook postBuild
   '';
diff --git a/pkgs/development/libraries/java/swt/default.nix b/pkgs/development/libraries/java/swt/default.nix
index 4c900ed21ac6..9f45787e91e4 100644
--- a/pkgs/development/libraries/java/swt/default.nix
+++ b/pkgs/development/libraries/java/swt/default.nix
@@ -5,7 +5,7 @@
 , pkg-config
 , atk
 , glib
-, gtk2
+, gtk
 , jdk
 , libGL
 , libGLU
@@ -63,7 +63,7 @@ in stdenv.mkDerivation rec {
   ];
   buildInputs = [
     atk
-    gtk2
+    gtk
     jdk
     libGL
     libGLU
diff --git a/pkgs/tools/misc/modelio/default.nix b/pkgs/tools/misc/modelio/default.nix
deleted file mode 100644
index 18c33c38ae9f..000000000000
--- a/pkgs/tools/misc/modelio/default.nix
+++ /dev/null
@@ -1,148 +0,0 @@
-# Ref.: https://fzakaria.com/2020/07/20/packaging-a-maven-application-with-nix.html
-
-{ lib
-, stdenv
-, fetchFromGitHub
-, fetchurl
-, makeWrapper
-, eclipse-sdk
-, maven3
-, openjdk8_headless
-, atk
-, cairo
-, freetype
-, gcc
-, glib
-, glibc
-, gtk2
-, jre8
-, libXtst
-, perl
-, python
-, swt
-, webkitgtk
-}:
-
-with lib;
-
-let
-  pname = "modelio";
-  version = "4.1.0";
-  src = fetchFromGitHub {
-    owner = "modelioopensource";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "02hd2ldslppby0l4qzb8nr17dnzckir4rjp3bri6slj6422kfds1";
-  };
-
-  maven360 = maven3.overrideAttrs (oldAttrs: rec {
-    pname = "apache-maven";
-    version = "3.6.0";
-    src = fetchurl {
-      url = "https://archive.apache.org/dist/maven/maven-3/${version}/binaries/${pname}-${version}-bin.tar.gz";
-      sha256 = "0ds61yy6hs7jgmld64b65ss6kpn5cwb186hw3i4il7vaydm386va";
-    };
-  });
-
-  # maven-jdk8 = maven.override {
-  #   jdk = openjdk8;
-  # };
-
-  # Perform fake build to a fixed-output derivation of the files downloaded from
-  # maven central.
-  dependencies = stdenv.mkDerivation {
-    name = "${pname}-${version}-dependencies";
-    src = ./.;
-
-    nativeBuildInputs = [ maven360 openjdk8_headless ];
-
-    buildPhase = ''
-      while mvn \
-        --define maven.repo.local=$out/.m2 \
-        --define maven.wagon.rto=5000 \
-        package; \
-        [ $? = 1]; do
-          printf "%s\n" "Timeout, restart maven to continue downloading"
-        done
-    '';
-
-    # Keep only *.{pom,jar,sha1,nbm}, and delete all ephemeral files with
-    # lastModfied timestamps inside.
-    installPhase = ''
-      find $out/.m2 -type f \
-        -regex \
-        '.+\(\.lastUpdated\|resolver-status\.properties\|_remote\.repositories\)' \
-        -delete
-    '';
-
-    outputHashAlgo = "sha256";
-    outputHashMode = "recursive";
-    outputHash = "sha256-Ap+NMST9N34/3DX5rWndG3dxu7jrIY+wwWSUAvieGZs=";
-  };
-in stdenv.mkDerivation rec {
-  inherit pname version src;
-
-  nativeBuildInputs = [
-    eclipse-sdk
-    maven360
-    openjdk8_headless
-  ];
-
-  buildInputs = [
-    atk # libatk
-    cairo # libcairo
-    freetype # libfreetype.so.6
-    gcc # stdc++ 6
-    glib # libglib2
-    glibc # libc6
-    gtk2 # libgtk2
-    jre8 # java 8
-    libXtst # libxtst6
-    perl # plugins/**/bin/{antRun.pl,runant.pl,...}
-    python # plugins/**/bin/{runant.py,...}
-    swt #
-    webkitgtk # libwebkitgtk-1.0
-  ];
-
-  # patches = [ ./pom.xml.patch ];
-
-  buildPhase = ''
-    # 'maven.repo.local' must be writable, so copy it out of the nix store.
-    cp --archive ${dependencies}/.m2 ./ && chmod --recursive +w .m2
-
-    pwd
-    ls -la
-    ls -la .m2
-
-    mvn --offline \
-      --file AGGREGATOR/pom.xml \
-      --define maven.repo.local=$(pwd)/.m2 \
-      package
-  '';
-
-  installPhase = ''
-    mkdir --parents $out/bin
-
-    install -D --mode=644 \
-      "$src/products/target/products/org.modelio.product/linux/gtk/x86_64/Modelio 4.1/*" \
-      --target $out
-
-    ln --symbolic $out/usr/lib/modelio-open-source4.1/modelio $out/bin/modelio
-    ln --symbolic $out/usr/lib/modelio-open-source4.1/modelio.sh $out/bin/modelio.sh
-
-    rm --recursive --force $out/usr/lib/modelio-open-source4.1/jre
-    ln --symbolic ${jre8.home}/jre $out/usr/lib/modelio-open-source4.1/jre
-
-    rm --recursive --force $out/lib
-    ln --symbolic ${dependencies}/.m2 $out/lib
-  '';
-
-  meta = with lib; {
-    description = "Free, extensible modeling environment for UML and BPMN";
-    homepage = "https://www.modelio.org";
-    changelog = "https://github.com/ModelioOpenSource/Modelio/releases";
-    platforms = [ "x86_64-linux" ];
-    maintainers = with maintainers; [ yuu ];
-    license = licenses.gpl3;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b6fa9097a18b..0d2d4ad9b778 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4570,10 +4570,6 @@ with pkgs;
     inherit (gst_all_1) gstreamer gst-plugins-base;
   };
 
-  modelio = callPackage ../tools/misc/modelio {
-    inherit (eclipses) eclipse-sdk;
-  };
-
   mons = callPackage ../tools/misc/mons {};
 
   monsoon = callPackage ../tools/security/monsoon {};
@@ -23100,12 +23096,15 @@ with pkgs;
 
   smack = callPackage ../development/libraries/java/smack { };
 
-  swt = callPackage ../development/libraries/java/swt { };
+  swt = callPackage ../development/libraries/java/swt { 
+    gtk = gtk2;
+  };
+
   swt_jdk8 = callPackage ../development/libraries/java/swt {
+    gtk = gtk2;
     jdk = jdk8;
   };
 
-
   ### DEVELOPMENT / LIBRARIES / JAVASCRIPT
 
   yuicompressor = callPackage ../development/tools/yuicompressor { };
@@ -35851,6 +35850,13 @@ with pkgs;
 
   jflap = callPackage ../applications/science/engineering/jflap { };
 
+  modelio = callPackage ../applications/science/engineering/modelio {
+    inherit (eclipses) eclipse-sdk;
+    gtk = lib.getDev gtk3;
+  };
+  
+  };
+
   strictdoc = python3.pkgs.callPackage ../applications/science/engineering/strictdoc { };
 
   ### SCIENCE / ELECTRONICS
