From: =?utf-8?q?Andr=C3=A9_Vitor_de_Lima_Matos?= <andre.vmatos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] kdevelop: move to kde/gear release 22.04.2
Date: Tue, 21 Jun 2022 04:26:45 +0000
Message-ID: <178399.patch.62a4d1276921@nixpkgs.nixlore.dev>
In-Reply-To: <178399@nixpkgs.nixlore.dev>
References: <178399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178399/commits/62a4d12769213ee86c0b6ead55d700e9cdf29276
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, use python 3.9 to build kdev-python plugin, broken on python 3.10.
---
 .../editors/kdevelop5/kdev-php.nix            | 24 ------
 .../editors/kdevelop5/kdev-python.nix         | 28 -------
 .../editors/kdevelop5/kdevelop-pg-qt.nix      | 33 ---------
 .../editors/kdevelop5/kdevelop.nix            | 73 -------------------
 .../editors/kdevelop5/wrapper.nix             |  7 --
 pkgs/applications/kde/default.nix             |  5 ++
 pkgs/applications/kde/kdevelop/kdev-php.nix   | 18 +++++
 .../applications/kde/kdevelop/kdev-python.nix | 28 +++++++
 .../kde/kdevelop/kdevelop-pg-qt.nix           | 29 ++++++++
 pkgs/applications/kde/kdevelop/kdevelop.nix   | 71 ++++++++++++++++++
 pkgs/applications/kde/kdevelop/wrapper.nix    |  7 ++
 pkgs/top-level/aliases.nix                    |  3 +-
 pkgs/top-level/all-packages.nix               | 13 ----
 13 files changed, 160 insertions(+), 179 deletions(-)
 delete mode 100644 pkgs/applications/editors/kdevelop5/kdev-php.nix
 delete mode 100644 pkgs/applications/editors/kdevelop5/kdev-python.nix
 delete mode 100644 pkgs/applications/editors/kdevelop5/kdevelop-pg-qt.nix
 delete mode 100644 pkgs/applications/editors/kdevelop5/kdevelop.nix
 delete mode 100644 pkgs/applications/editors/kdevelop5/wrapper.nix
 create mode 100644 pkgs/applications/kde/kdevelop/kdev-php.nix
 create mode 100644 pkgs/applications/kde/kdevelop/kdev-python.nix
 create mode 100644 pkgs/applications/kde/kdevelop/kdevelop-pg-qt.nix
 create mode 100644 pkgs/applications/kde/kdevelop/kdevelop.nix
 create mode 100644 pkgs/applications/kde/kdevelop/wrapper.nix

diff --git a/pkgs/applications/editors/kdevelop5/kdev-php.nix b/pkgs/applications/editors/kdevelop5/kdev-php.nix
deleted file mode 100644
index 8308830efccc..000000000000
--- a/pkgs/applications/editors/kdevelop5/kdev-php.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ stdenv, lib, fetchurl, cmake, extra-cmake-modules, threadweaver, ktexteditor, kdevelop-unwrapped, kdevelop-pg-qt }:
-
-stdenv.mkDerivation rec {
-  pname = "kdev-php";
-  version = "5.6.2";
-
-  src = fetchurl {
-    url = "mirror://kde/stable/kdevelop/${version}/src/${pname}-${version}.tar.xz";
-    hash = "sha256-8Qg9rsK4x1LeGgRB0Pn3InSx4tKccjAF7Xjc+Lpxfgw=";
-  };
-
-  nativeBuildInputs = [ cmake extra-cmake-modules ];
-  buildInputs = [ kdevelop-pg-qt threadweaver ktexteditor kdevelop-unwrapped ];
-
-  dontWrapQtApps = true;
-
-  meta = with lib; {
-    maintainers = [ maintainers.aanderse ];
-    platforms = platforms.linux;
-    description = "PHP support for KDevelop";
-    homepage = "https://www.kdevelop.org";
-    license = [ licenses.gpl2 ];
-  };
-}
diff --git a/pkgs/applications/editors/kdevelop5/kdev-python.nix b/pkgs/applications/editors/kdevelop5/kdev-python.nix
deleted file mode 100644
index 374b4224ca6b..000000000000
--- a/pkgs/applications/editors/kdevelop5/kdev-python.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ stdenv, lib, fetchurl, cmake, extra-cmake-modules, threadweaver, ktexteditor, kdevelop-unwrapped, python }:
-
-stdenv.mkDerivation rec {
-  pname = "kdev-python";
-  version = "5.6.2";
-
-  src = fetchurl {
-    url = "mirror://kde/stable/kdevelop/${version}/src/${pname}-${version}.tar.xz";
-    hash = "sha256-IPm3cblhJi3tmGpPMrjSWa2fe8SLsp6sCl1YU74dkX8=";
-  };
-
-  cmakeFlags = [
-    "-DPYTHON_EXECUTABLE=${python}/bin/python"
-  ];
-
-  nativeBuildInputs = [ cmake extra-cmake-modules ];
-  buildInputs = [ threadweaver ktexteditor kdevelop-unwrapped ];
-
-  dontWrapQtApps = true;
-
-  meta = with lib; {
-    maintainers = [ maintainers.aanderse ];
-    platforms = platforms.linux;
-    description = "Python support for KDevelop";
-    homepage = "https://www.kdevelop.org";
-    license = [ licenses.gpl2 ];
-  };
-}
diff --git a/pkgs/applications/editors/kdevelop5/kdevelop-pg-qt.nix b/pkgs/applications/editors/kdevelop5/kdevelop-pg-qt.nix
deleted file mode 100644
index e1478ef6a03c..000000000000
--- a/pkgs/applications/editors/kdevelop5/kdevelop-pg-qt.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ lib, stdenv, fetchurl, cmake, pkg-config, extra-cmake-modules, qtbase }:
-
-let
-  pname = "kdevelop-pg-qt";
-  version = "2.2.1";
-
-in
-stdenv.mkDerivation rec {
-  name = "${pname}-${version}";
-
-  src = fetchurl {
-    url = "mirror://kde/stable/${pname}/${version}/src/${name}.tar.xz";
-    sha256 = "0ay6m6j6zgrbcm48f14bass83bk4w5qnx76xihc05p69i9w32ff1";
-  };
-
-  nativeBuildInputs = [ cmake pkg-config extra-cmake-modules ];
-
-  buildInputs = [ qtbase ];
-
-  dontWrapQtApps = true;
-
-  meta = with lib; {
-    maintainers = [ maintainers.ambrop72 ];
-    platforms = platforms.linux;
-    description = "Parser-generator from KDevplatform";
-    longDescription = ''
-      KDevelop-PG-Qt is the parser-generator from KDevplatform.
-      It is used for some KDevelop-languagesupport-plugins (Ruby, PHP, CSS...).
-    '';
-    homepage = "https://www.kdevelop.org";
-    license = with lib.licenses; [ lgpl2Plus ];
-  };
-}
diff --git a/pkgs/applications/editors/kdevelop5/kdevelop.nix b/pkgs/applications/editors/kdevelop5/kdevelop.nix
deleted file mode 100644
index 37ede94fa193..000000000000
--- a/pkgs/applications/editors/kdevelop5/kdevelop.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-
-{ mkDerivation, lib, fetchurl, cmake, gettext, pkg-config, extra-cmake-modules
-, qtquickcontrols, qtwebkit, qttools, kde-cli-tools, qtbase
-, kconfig, kdeclarative, kdoctools, kiconthemes, ki18n, kitemmodels, kitemviews
-, kjobwidgets, kcmutils, kio, knewstuff, knotifyconfig, kparts, ktexteditor
-, threadweaver, kxmlgui, kwindowsystem, grantlee, kcrash, karchive, kguiaddons
-, plasma-framework, krunner, kdevelop-pg-qt, shared-mime-info, libkomparediff2
-, libksysguard, konsole, llvmPackages, makeWrapper, kpurpose, boost
-}:
-
-mkDerivation rec {
-  pname = "kdevelop";
-  version = "5.6.2";
-
-  src = fetchurl {
-    url = "mirror://kde/stable/${pname}/${version}/src/${pname}-${version}.tar.xz";
-    sha256 = "sha256-D4a8P+U/dhwePj91RFd6DEFDO+i/8xDPLnKfdvQ2O/Y=";
-  };
-
-  nativeBuildInputs = [
-    cmake gettext pkg-config extra-cmake-modules makeWrapper
-  ];
-
-  buildInputs = [
-    kdevelop-pg-qt
-    llvmPackages.llvm llvmPackages.libclang
-  ];
-
-  propagatedBuildInputs = [
-    qtquickcontrols qtwebkit boost libkomparediff2
-    kconfig kdeclarative kdoctools kiconthemes ki18n kitemmodels kitemviews
-    kjobwidgets kcmutils kio knewstuff knotifyconfig kparts ktexteditor
-    threadweaver kxmlgui kwindowsystem grantlee plasma-framework krunner
-    shared-mime-info libksysguard konsole kcrash karchive kguiaddons kpurpose
-  ];
-
-  # https://cgit.kde.org/kdevelop.git/commit/?id=716372ae2e8dff9c51e94d33443536786e4bd85b
-  # required as nixos seems to be unable to find CLANG_BUILTIN_DIR
-  cmakeFlags = [
-    "-DCLANG_BUILTIN_DIR=${llvmPackages.libclang.lib}/lib/clang/${lib.getVersion llvmPackages.clang}/include"
-  ];
-
-  dontWrapQtApps = true;
-
-  postInstall = ''
-    # The kdevelop! script (shell environment) needs qdbus and kioclient5 in PATH.
-    wrapProgram "$out/bin/kdevelop!" \
-      --prefix PATH ":" "${lib.makeBinPath [ qttools kde-cli-tools ]}"
-
-    wrapQtApp "$out/bin/kdevelop"
-
-    # Fix the (now wrapped) kdevelop! to find things in right places:
-    # - Fixup the one use where KDEV_BASEDIR is assumed to contain kdevelop.
-    kdev_fixup_sed+=";s|\\\$KDEV_BASEDIR/kdevelop|$out/bin/kdevelop|"
-    sed -E -i "$kdev_fixup_sed" "$out/bin/.kdevelop!-wrapped"
-  '';
-
-  meta = with lib; {
-    maintainers = [ maintainers.ambrop72 ];
-    platforms = platforms.linux;
-    description = "KDE official IDE";
-    longDescription =
-      ''
-        A free, opensource IDE (Integrated Development Environment)
-        for MS Windows, Mac OsX, Linux, Solaris and FreeBSD. It is a
-        feature-full, plugin extendable IDE for C/C++ and other
-        programing languages. It is based on KDevPlatform, KDE and Qt
-        libraries and is under development since 1998.
-      '';
-    homepage = "https://www.kdevelop.org";
-    license = with licenses; [ gpl2Plus lgpl2Plus ];
-  };
-}
diff --git a/pkgs/applications/editors/kdevelop5/wrapper.nix b/pkgs/applications/editors/kdevelop5/wrapper.nix
deleted file mode 100644
index 86d3de9eb39a..000000000000
--- a/pkgs/applications/editors/kdevelop5/wrapper.nix
+++ /dev/null
@@ -1,7 +0,0 @@
-{ symlinkJoin, kdevelop-unwrapped, plugins ? null }:
-
-symlinkJoin {
-  name = "kdevelop-with-plugins";
-
-  paths = [ kdevelop-unwrapped ] ++ (if plugins != null then plugins else []);
-}
diff --git a/pkgs/applications/kde/default.nix b/pkgs/applications/kde/default.nix
index c390e004c8cc..cb661d438cf6 100644
--- a/pkgs/applications/kde/default.nix
+++ b/pkgs/applications/kde/default.nix
@@ -122,6 +122,11 @@ let
       kdenlive = callPackage ./kdenlive {};
       kdepim-runtime = callPackage ./kdepim-runtime {};
       kdepim-addons = callPackage ./kdepim-addons.nix {};
+      kdevelop-pg-qt = callPackage ./kdevelop/kdevelop-pg-qt.nix {};
+      kdevelop-unwrapped = callPackage ./kdevelop/kdevelop.nix {};
+      kdev-php = callPackage ./kdevelop/kdev-php.nix {};
+      kdev-python = callPackage ./kdevelop/kdev-python.nix {};
+      kdevelop = callPackage ./kdevelop/wrapper.nix {};
       kdf = callPackage ./kdf.nix {};
       kdialog = callPackage ./kdialog.nix {};
       kdiamond = callPackage ./kdiamond.nix {};
diff --git a/pkgs/applications/kde/kdevelop/kdev-php.nix b/pkgs/applications/kde/kdevelop/kdev-php.nix
new file mode 100644
index 000000000000..46c4af8c1c07
--- /dev/null
+++ b/pkgs/applications/kde/kdevelop/kdev-php.nix
@@ -0,0 +1,18 @@
+{ mkDerivation, lib, cmake, extra-cmake-modules, threadweaver, ktexteditor, kdevelop-unwrapped, kdevelop-pg-qt }:
+
+mkDerivation rec {
+  pname = "kdev-php";
+
+  nativeBuildInputs = [ cmake extra-cmake-modules ];
+  buildInputs = [ kdevelop-pg-qt threadweaver ktexteditor kdevelop-unwrapped ];
+
+  dontWrapQtApps = true;
+
+  meta = with lib; {
+    maintainers = [ maintainers.aanderse ];
+    platforms = platforms.linux;
+    description = "PHP support for KDevelop";
+    homepage = "https://www.kdevelop.org";
+    license = [ licenses.gpl2 ];
+  };
+}
diff --git a/pkgs/applications/kde/kdevelop/kdev-python.nix b/pkgs/applications/kde/kdevelop/kdev-python.nix
new file mode 100644
index 000000000000..66335429bdd1
--- /dev/null
+++ b/pkgs/applications/kde/kdevelop/kdev-python.nix
@@ -0,0 +1,28 @@
+{ mkDerivation, lib, cmake, extra-cmake-modules
+, threadweaver, ktexteditor, kdevelop-unwrapped, python39
+}:
+let
+  # FIXME: stick with python 3.9 until MR supporting 3.10 is ready:
+  # https://invent.kde.org/kdevelop/kdev-python/-/merge_requests/16
+  python = python39;
+in
+mkDerivation rec {
+  pname = "kdev-python";
+
+  cmakeFlags = [
+    "-DPYTHON_EXECUTABLE=${python}/bin/python"
+  ];
+
+  nativeBuildInputs = [ cmake extra-cmake-modules ];
+  buildInputs = [ threadweaver ktexteditor kdevelop-unwrapped ];
+
+  dontWrapQtApps = true;
+
+  meta = with lib; {
+    maintainers = [ maintainers.aanderse ];
+    platforms = platforms.linux;
+    description = "Python support for KDevelop";
+    homepage = "https://www.kdevelop.org";
+    license = [ licenses.gpl2 ];
+  };
+}
diff --git a/pkgs/applications/kde/kdevelop/kdevelop-pg-qt.nix b/pkgs/applications/kde/kdevelop/kdevelop-pg-qt.nix
new file mode 100644
index 000000000000..f96e8cf6b677
--- /dev/null
+++ b/pkgs/applications/kde/kdevelop/kdevelop-pg-qt.nix
@@ -0,0 +1,29 @@
+{ lib, stdenv, fetchurl, cmake, pkg-config, extra-cmake-modules, qtbase }:
+
+stdenv.mkDerivation rec {
+  pname = "kdevelop-pg-qt";
+  version = "2.2.1";
+
+  src = fetchurl {
+    url = "mirror://kde/stable/${pname}/${version}/src/${pname}-${version}.tar.xz";
+    sha256 = "0ay6m6j6zgrbcm48f14bass83bk4w5qnx76xihc05p69i9w32ff1";
+  };
+
+  nativeBuildInputs = [ cmake pkg-config extra-cmake-modules ];
+
+  buildInputs = [ qtbase ];
+
+  dontWrapQtApps = true;
+
+  meta = with lib; {
+    maintainers = [ maintainers.ambrop72 ];
+    platforms = platforms.linux;
+    description = "Parser-generator from KDevplatform";
+    longDescription = ''
+      KDevelop-PG-Qt is the parser-generator from KDevplatform.
+      It is used for some KDevelop-languagesupport-plugins (Ruby, PHP, CSS...).
+    '';
+    homepage = "https://www.kdevelop.org";
+    license = with lib.licenses; [ lgpl2Plus ];
+  };
+}
diff --git a/pkgs/applications/kde/kdevelop/kdevelop.nix b/pkgs/applications/kde/kdevelop/kdevelop.nix
new file mode 100644
index 000000000000..4e7f576398e5
--- /dev/null
+++ b/pkgs/applications/kde/kdevelop/kdevelop.nix
@@ -0,0 +1,71 @@
+{ mkDerivation, lib, cmake, gettext, pkg-config, extra-cmake-modules
+, qtquickcontrols, qtwebkit, qttools, kde-cli-tools, qtbase
+, kconfig, kdeclarative, kdoctools, kiconthemes, ki18n, kitemmodels, kitemviews
+, kjobwidgets, kcmutils, kio, knewstuff, knotifyconfig, kparts, ktexteditor
+, threadweaver, kxmlgui, kwindowsystem, grantlee, kcrash, karchive, kguiaddons
+, plasma-framework, krunner, kdevelop-pg-qt, shared-mime-info, libkomparediff2
+, libksysguard, konsole, llvmPackages_13, makeWrapper, kpurpose, boost
+, qtwebengine, cppcheck
+}:
+
+let
+  llvmPackages = llvmPackages_13;
+in
+mkDerivation rec {
+  pname = "kdevelop";
+
+  nativeBuildInputs = [
+    cmake gettext pkg-config extra-cmake-modules makeWrapper
+  ];
+
+  buildInputs = [
+    kdevelop-pg-qt
+    llvmPackages.llvm llvmPackages.libclang
+  ];
+
+  propagatedBuildInputs = [
+    qtquickcontrols qtwebkit boost libkomparediff2
+    kconfig kdeclarative kdoctools kiconthemes ki18n kitemmodels kitemviews
+    kjobwidgets kcmutils kio knewstuff knotifyconfig kparts ktexteditor
+    threadweaver kxmlgui kwindowsystem grantlee plasma-framework krunner
+    shared-mime-info libksysguard konsole kcrash karchive kguiaddons kpurpose
+    cppcheck qtwebengine
+  ];
+
+  # https://cgit.kde.org/kdevelop.git/commit/?id=716372ae2e8dff9c51e94d33443536786e4bd85b
+  # required as nixos seems to be unable to find CLANG_BUILTIN_DIR
+  cmakeFlags = [
+    "-DCLANG_BUILTIN_DIR=${llvmPackages.libclang.lib}/lib/clang/${lib.getVersion llvmPackages.clang}/include"
+  ];
+
+  dontWrapQtApps = true;
+
+  postInstall = ''
+    # The kdevelop! script (shell environment) needs qdbus and kioclient5 in PATH.
+    wrapProgram "$out/bin/kdevelop!" \
+      --prefix PATH ":" "${lib.makeBinPath [ qttools kde-cli-tools ]}"
+
+    wrapQtApp "$out/bin/kdevelop"
+
+    # Fix the (now wrapped) kdevelop! to find things in right places:
+    # - Fixup the one use where KDEV_BASEDIR is assumed to contain kdevelop.
+    kdev_fixup_sed+=";s|\\\$KDEV_BASEDIR/kdevelop|$out/bin/kdevelop|"
+    sed -E -i "$kdev_fixup_sed" "$out/bin/.kdevelop!-wrapped"
+  '';
+
+  meta = with lib; {
+    maintainers = [ maintainers.ambrop72 ];
+    platforms = platforms.linux;
+    description = "KDE official IDE";
+    longDescription =
+      ''
+        A free, opensource IDE (Integrated Development Environment)
+        for MS Windows, Mac OsX, Linux, Solaris and FreeBSD. It is a
+        feature-full, plugin extendable IDE for C/C++ and other
+        programing languages. It is based on KDevPlatform, KDE and Qt
+        libraries and is under development since 1998.
+      '';
+    homepage = "https://www.kdevelop.org";
+    license = with licenses; [ gpl2Plus lgpl2Plus ];
+  };
+}
diff --git a/pkgs/applications/kde/kdevelop/wrapper.nix b/pkgs/applications/kde/kdevelop/wrapper.nix
new file mode 100644
index 000000000000..86d3de9eb39a
--- /dev/null
+++ b/pkgs/applications/kde/kdevelop/wrapper.nix
@@ -0,0 +1,7 @@
+{ symlinkJoin, kdevelop-unwrapped, plugins ? null }:
+
+symlinkJoin {
+  name = "kdevelop-with-plugins";
+
+  paths = [ kdevelop-unwrapped ] ++ (if plugins != null then plugins else []);
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index bd19a8d3059d..f1a7cce4e360 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1646,7 +1646,8 @@ mapAliases ({
     ffmpegthumbs filelight granatier gwenview k3b kactivitymanagerd kaddressbook
     kalendar kalzium kapman kapptemplate kate katomic kblackbox kblocks kbounce
     kcachegrind kcalc kcharselect kcolorchooser kde-cli-tools kde-gtk-config
-    kdenlive kdeplasma-addons kdf kdialog kdiamond keditbookmarks kfind kfloppy
+    kdenlive kdeplasma-addons kdevelop-pg-qt kdevelop-unwrapped kdev-php
+    kdev-python kdevelop kdf kdialog kdiamond keditbookmarks kfind kfloppy
     kgamma5 kget kgpg khelpcenter kig kigo killbots kinfocenter kitinerary
     kleopatra klettres klines kmag kmail kmenuedit kmines kmix kmplot
     knavalbattle knetwalk knights kollision kolourpaint kompare konsole kontact
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4694c54a65b9..accc422b8a6a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27742,19 +27742,6 @@ with pkgs;
 
   kdeltachat = libsForQt5.callPackage ../applications/networking/instant-messengers/kdeltachat { };
 
-  kdevelop-pg-qt = libsForQt5.callPackage ../applications/editors/kdevelop5/kdevelop-pg-qt.nix { };
-
-  kdevelop-unwrapped = libsForQt5.callPackage ../applications/editors/kdevelop5/kdevelop.nix {
-    llvmPackages = llvmPackages_10;
-  };
-
-  kdev-php = libsForQt5.callPackage ../applications/editors/kdevelop5/kdev-php.nix { };
-  kdev-python = libsForQt5.callPackage ../applications/editors/kdevelop5/kdev-python.nix {
-    python = python3;
-  };
-
-  kdevelop = libsForQt5.callPackage ../applications/editors/kdevelop5/wrapper.nix { };
-
   kepubify = callPackage ../tools/misc/kepubify { };
 
   kermit = callPackage ../tools/misc/kermit { };
