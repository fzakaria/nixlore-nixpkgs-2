From: "chayleaf" <chayleaf-git@pavluk.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jnethack: init at 3.6.7-0.1
Date: Thu, 03 Aug 2023 06:04:24 +0000
Message-ID: <246918.patch.a5188c855860@nixpkgs.nixlore.dev>
In-Reply-To: <246918@nixpkgs.nixlore.dev>
References: <246918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246918/commits/a5188c855860039392b1a78c06ca0e972f83255e
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/nethack/default.nix  | 208 ++------------------------------
 pkgs/games/nethack/generic.nix  | 208 ++++++++++++++++++++++++++++++++
 pkgs/games/nethack/jnethack.nix |  49 ++++++++
 pkgs/top-level/all-packages.nix |   2 +
 4 files changed, 271 insertions(+), 196 deletions(-)
 create mode 100644 pkgs/games/nethack/generic.nix
 create mode 100644 pkgs/games/nethack/jnethack.nix

diff --git a/pkgs/games/nethack/default.nix b/pkgs/games/nethack/default.nix
index c9f804c43e15..c75a9ab0b6ea 100644
--- a/pkgs/games/nethack/default.nix
+++ b/pkgs/games/nethack/default.nix
@@ -1,62 +1,15 @@
 {
   stdenv,
   lib,
+  callPackage,
   fetchurl,
-  coreutils,
-  ncurses,
-  gzip,
-  flex,
-  bison,
-  less,
-  buildPackages,
   x11Mode ? false,
   qtMode ? false,
-  libXaw,
-  libXext,
-  libXpm,
-  bdftopcf,
-  mkfontdir,
-  pkg-config,
-  qt5,
-  copyDesktopItems,
-  makeDesktopItem,
 }:
 
-let
-  platform =
-    if stdenv.hostPlatform.isUnix then
-      "unix"
-    else
-      throw "Unknown platform for NetHack: ${stdenv.hostPlatform.system}";
-  unixHint =
-    if x11Mode then
-      "linux-x11"
-    else if qtMode then
-      "linux-qt4"
-    else if stdenv.hostPlatform.isLinux then
-      "linux"
-    else if stdenv.hostPlatform.isDarwin then
-      "macosx10.14"
-    # We probably want something different for Darwin
-    else
-      "unix";
-  userDir = "~/.config/nethack";
-  binPath = lib.makeBinPath [
-    coreutils
-    less
-  ];
-
-in
-stdenv.mkDerivation rec {
+callPackage ./generic.nix rec {
+  gameName = "nethack";
   version = "3.6.7";
-  pname =
-    if x11Mode then
-      "nethack-x11"
-    else if qtMode then
-      "nethack-qt"
-    else
-      "nethack";
-
   src = fetchurl {
     url = "https://nethack.org/download/${version}/nethack-${
       lib.replaceStrings [ "." ] [ "" ] version
@@ -64,170 +17,33 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-mM9n323r+WaKYXRaqEwJvKs2Ll0z9blE7FFV1E0qrLI=";
   };
 
-  buildInputs =
-    [ ncurses ]
-    ++ lib.optionals x11Mode [
-      libXaw
-      libXext
-      libXpm
-    ]
-    ++ lib.optionals qtMode [
-      gzip
-      qt5.qtbase.bin
-      qt5.qtmultimedia.bin
-    ];
-
-  nativeBuildInputs =
-    [
-      flex
-      bison
-      copyDesktopItems
-    ]
-    ++ lib.optionals x11Mode [
-      mkfontdir
-      bdftopcf
-    ]
-    ++ lib.optionals qtMode [
-      pkg-config
-      mkfontdir
-      qt5.qtbase.dev
-      qt5.qtmultimedia.dev
-      qt5.wrapQtAppsHook
-      bdftopcf
-    ];
-
-  makeFlags = [ "PREFIX=$(out)" ];
-
-  postPatch = ''
-    sed -e '/^ *cd /d' -i sys/unix/nethack.sh
-    sed \
-      -e 's/^YACC *=.*/YACC = bison -y/' \
-      -e 's/^LEX *=.*/LEX = flex/' \
-      -i sys/unix/Makefile.utl
-    sed \
-      -e 's,^WINQT4LIB =.*,WINQT4LIB = `pkg-config Qt5Gui --libs` \\\
-            `pkg-config Qt5Widgets --libs` \\\
-            `pkg-config Qt5Multimedia --libs`,' \
-      -i sys/unix/Makefile.src
-    sed \
-      -e 's,^CFLAGS=-g,CFLAGS=,' \
-      -e 's,/bin/gzip,${gzip}/bin/gzip,g' \
-      -e 's,^WINTTYLIB=.*,WINTTYLIB=-lncurses,' \
-      -i sys/unix/hints/linux
-    sed \
-      -e 's,^#WANT_WIN_CURSES=1$,WANT_WIN_CURSES=1,' \
-      -e 's,^CC=.*$,CC=${stdenv.cc.targetPrefix}cc,' \
-      -e 's,^HACKDIR=.*$,HACKDIR=\$(PREFIX)/games/lib/\$(GAME)dir,' \
-      -e 's,^SHELLDIR=.*$,SHELLDIR=\$(PREFIX)/games,' \
-      -e 's,^CFLAGS=-g,CFLAGS=,' \
-      -i sys/unix/hints/macosx10.14
-    sed -e '/define CHDIR/d' -i include/config.h
-    ${lib.optionalString qtMode ''
-      sed \
-        -e 's,^QTDIR *=.*,QTDIR=${qt5.qtbase.dev},' \
-        -e 's,CFLAGS.*QtGui.*,CFLAGS += `pkg-config Qt5Gui --cflags`,' \
-        -e 's,CFLAGS+=-DCOMPRESS.*,CFLAGS+=-DCOMPRESS=\\"${gzip}/bin/gzip\\" \\\
-          -DCOMPRESS_EXTENSION=\\".gz\\",' \
-        -e 's,moc-qt4,moc,' \
-        -i sys/unix/hints/linux-qt4
-    ''}
-    ${lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform)
-      # If we're cross-compiling, replace the paths to the data generation tools
-      # with the ones from the build platform's nethack package, since we can't
-      # run the ones we've built here.
-      ''
-        ${buildPackages.perl}/bin/perl -p \
-          -e 's,[a-z./]+/(makedefs|dgn_comp|lev_comp|dlb)(?!\.),${buildPackages.nethack}/libexec/nethack/\1,g' \
-          -i sys/unix/Makefile.*
-      ''
-    }
-    sed -i -e '/rm -f $(MAKEDEFS)/d' sys/unix/Makefile.src
-    # Fix building on darwin where otherwise __has_attribute fails with an empty parameter
-    sed -e 's/define __warn_unused_result__ .*/define __warn_unused_result__ __unused__/' -i include/tradstdc.h
-    sed -e 's/define warn_unused_result .*/define warn_unused_result __unused__/' -i include/tradstdc.h
-  '';
-
-  configurePhase = ''
-    pushd sys/${platform}
-    ${lib.optionalString (platform == "unix") ''
-      sh setup.sh hints/${unixHint}
-    ''}
-    popd
-  '';
-
-  # https://github.com/NixOS/nixpkgs/issues/294751
-  enableParallelBuilding = false;
-
-  preFixup = lib.optionalString qtMode ''
-    wrapQtApp "$out/games/nethack"
-  '';
-
-  postInstall = ''
-    mkdir -p $out/games/lib/nethackuserdir
-    for i in xlogfile logfile perm record save; do
-      mv $out/games/lib/nethackdir/$i $out/games/lib/nethackuserdir
-    done
-
-    mkdir -p $out/bin
-    cat <<EOF >$out/bin/nethack
-    #! ${stdenv.shell} -e
-    PATH=${binPath}:\$PATH
-
-    if [ ! -d ${userDir} ]; then
-      mkdir -p ${userDir}
-      cp -r $out/games/lib/nethackuserdir/* ${userDir}
-      chmod -R +w ${userDir}
-    fi
-
-    RUNDIR=\$(mktemp -d)
-
-    cleanup() {
-      rm -rf \$RUNDIR
-    }
-    trap cleanup EXIT
-
-    cd \$RUNDIR
-    for i in ${userDir}/*; do
-      ln -s \$i \$(basename \$i)
-    done
-    for i in $out/games/lib/nethackdir/*; do
-      ln -s \$i \$(basename \$i)
-    done
-    $out/games/nethack
-    EOF
-    chmod +x $out/bin/nethack
-    ${lib.optionalString x11Mode "mv $out/bin/nethack $out/bin/nethack-x11"}
-    ${lib.optionalString qtMode "mv $out/bin/nethack $out/bin/nethack-qt"}
-    install -Dm 555 util/{makedefs,dgn_comp,lev_comp} -t $out/libexec/nethack/
-    ${lib.optionalString (!(x11Mode || qtMode)) "install -Dm 555 util/dlb -t $out/libexec/nethack/"}
-  '';
+  inherit stdenv x11Mode qtMode;
 
   desktopItems = [
-    (makeDesktopItem {
+    {
       name = "NetHack";
       exec =
         if x11Mode then
-          "nethack-x11"
+          "${gameName}-x11"
         else if qtMode then
-          "nethack-qt"
+          "${gameName}-qt"
         else
-          "nethack";
-      icon = "nethack";
+          gameName;
+      icon = gameName;
       desktopName = "NetHack";
       comment = "NetHack is a single player dungeon exploration game";
       categories = [
         "Game"
         "ActionGame"
       ];
-    })
+    }
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Rogue-like game";
     homepage = "http://nethack.org/";
     license = "nethack";
-    platforms = if x11Mode then platforms.linux else platforms.unix;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = with lib.maintainers; [ abbradar ];
     mainProgram = "nethack";
   };
 }
diff --git a/pkgs/games/nethack/generic.nix b/pkgs/games/nethack/generic.nix
new file mode 100644
index 000000000000..39ada3100d6e
--- /dev/null
+++ b/pkgs/games/nethack/generic.nix
@@ -0,0 +1,208 @@
+{
+  stdenv,
+  lib,
+  coreutils,
+  ncurses,
+  gzip,
+  flex,
+  bison,
+  less,
+  buildPackages,
+  x11Mode ? false,
+  qtMode ? false,
+  libXaw,
+  libXext,
+  libXpm,
+  bdftopcf,
+  mkfontdir,
+  pkg-config,
+  qt5,
+  copyDesktopItems,
+  makeDesktopItem,
+  gameName,
+  version,
+  src,
+  meta,
+  desktopItems ? [ ],
+}:
+
+let
+  platform =
+    if stdenv.hostPlatform.isUnix then
+      "unix"
+    else
+      throw "Unknown platform for NetHack: ${stdenv.hostPlatform.system}";
+  unixHint =
+    if x11Mode then
+      "linux-x11"
+    else if qtMode then
+      "linux-qt4"
+    else if stdenv.hostPlatform.isLinux then
+      "linux"
+    else if stdenv.hostPlatform.isDarwin then
+      "macosx10.14"
+    # We probably want something different for Darwin
+    else
+      "unix";
+  userDir = "~/.config/${gameName}";
+  binPath = lib.makeBinPath [
+    coreutils
+    less
+  ];
+
+in
+stdenv.mkDerivation {
+  inherit version src;
+
+  pname =
+    if x11Mode then
+      "${gameName}-x11"
+    else if qtMode then
+      "${gameName}-qt"
+    else
+      gameName;
+
+  buildInputs =
+    [ ncurses ]
+    ++ lib.optionals x11Mode [
+      libXaw
+      libXext
+      libXpm
+    ]
+    ++ lib.optionals qtMode [
+      gzip
+      qt5.qtbase.bin
+      qt5.qtmultimedia.bin
+    ];
+
+  nativeBuildInputs =
+    [
+      flex
+      bison
+      copyDesktopItems
+    ]
+    ++ lib.optionals x11Mode [
+      mkfontdir
+      bdftopcf
+    ]
+    ++ lib.optionals qtMode [
+      pkg-config
+      mkfontdir
+      qt5.qtbase.dev
+      qt5.qtmultimedia.dev
+      qt5.wrapQtAppsHook
+      bdftopcf
+    ];
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  postPatch = ''
+    sed -e '/^ *cd /d' -i sys/unix/nethack.sh
+    sed \
+      -e 's/^YACC *=.*/YACC = bison -y/' \
+      -e 's/^LEX *=.*/LEX = flex/' \
+      -i sys/unix/Makefile.utl
+    sed \
+      -e 's,^WINQT4LIB =.*,WINQT4LIB = `pkg-config Qt5Gui --libs` \\\
+            `pkg-config Qt5Widgets --libs` \\\
+            `pkg-config Qt5Multimedia --libs`,' \
+      -i sys/unix/Makefile.src
+    sed \
+      -e 's,^CFLAGS=-g,CFLAGS=,' \
+      -e 's,/bin/gzip,${gzip}/bin/gzip,g' \
+      -e 's,^WINTTYLIB=.*,WINTTYLIB=-lncurses,' \
+      -i sys/unix/hints/linux
+    sed \
+      -e 's,^#WANT_WIN_CURSES=1$,WANT_WIN_CURSES=1,' \
+      -e 's,^CC=.*$,CC=${stdenv.cc.targetPrefix}cc,' \
+      -e 's,^HACKDIR=.*$,HACKDIR=\$(PREFIX)/games/lib/\$(GAME)dir,' \
+      -e 's,^SHELLDIR=.*$,SHELLDIR=\$(PREFIX)/games,' \
+      -e 's,^CFLAGS=-g,CFLAGS=,' \
+      -i sys/unix/hints/macosx10.14
+    sed -e '/define CHDIR/d' -i include/config.h
+    ${lib.optionalString qtMode ''
+      sed \
+        -e 's,^QTDIR *=.*,QTDIR=${qt5.qtbase.dev},' \
+        -e 's,CFLAGS.*QtGui.*,CFLAGS += `pkg-config Qt5Gui --cflags`,' \
+        -e 's,CFLAGS+=-DCOMPRESS.*,CFLAGS+=-DCOMPRESS=\\"${gzip}/bin/gzip\\" \\\
+          -DCOMPRESS_EXTENSION=\\".gz\\",' \
+        -e 's,moc-qt4,moc,' \
+        -i sys/unix/hints/linux-qt4
+    ''}
+    ${lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform)
+      # If we're cross-compiling, replace the paths to the data generation tools
+      # with the ones from the build platform's nethack package, since we can't
+      # run the ones we've built here.
+      ''
+        ${buildPackages.perl}/bin/perl -p \
+          -e 's,[a-z./]+/(makedefs|dgn_comp|lev_comp|dlb)(?!\.),${buildPackages.${gameName}}/libexec/${gameName}/\1,g' \
+          -i sys/unix/Makefile.*
+      ''
+    }
+    sed -i -e '/rm -f $(MAKEDEFS)/d' sys/unix/Makefile.src
+    # Fix building on darwin where otherwise __has_attribute fails with an empty parameter
+    sed -e 's/define __warn_unused_result__ .*/define __warn_unused_result__ __unused__/' -i include/tradstdc.h
+    sed -e 's/define warn_unused_result .*/define warn_unused_result __unused__/' -i include/tradstdc.h
+  '';
+
+  configurePhase = ''
+    pushd sys/${platform}
+    ${lib.optionalString (platform == "unix") ''
+      sh setup.sh hints/${unixHint}
+    ''}
+    popd
+  '';
+
+  # https://github.com/NixOS/nixpkgs/issues/294751
+  enableParallelBuilding = false;
+
+  preFixup = lib.optionalString qtMode ''
+    wrapQtApp "$out/games/${gameName}"
+  '';
+
+  postInstall = ''
+    mkdir -p $out/games/lib/${gameName}userdir
+    for i in xlogfile logfile perm record save; do
+      mv $out/games/lib/${gameName}dir/$i $out/games/lib/${gameName}userdir
+    done
+
+    mkdir -p $out/bin
+    cat <<EOF >$out/bin/${gameName}
+    #! ${stdenv.shell} -e
+    PATH=${binPath}:\$PATH
+
+    if [ ! -d ${userDir} ]; then
+      mkdir -p ${userDir}
+      cp -r $out/games/lib/${gameName}userdir/* ${userDir}
+      chmod -R +w ${userDir}
+    fi
+
+    RUNDIR=\$(mktemp -d)
+
+    cleanup() {
+      rm -rf \$RUNDIR
+    }
+    trap cleanup EXIT
+
+    cd \$RUNDIR
+    for i in ${userDir}/*; do
+      ln -s \$i \$(basename \$i)
+    done
+    for i in $out/games/lib/${gameName}dir/*; do
+      ln -s \$i \$(basename \$i)
+    done
+    $out/games/${gameName}
+    EOF
+    chmod +x $out/bin/${gameName}
+    ${lib.optionalString x11Mode "mv $out/bin/${gameName} $out/bin/${gameName}-x11"}
+    ${lib.optionalString qtMode "mv $out/bin/${gameName} $out/bin/${gameName}-qt"}
+    install -Dm 555 util/{makedefs,dgn_comp,lev_comp} -t $out/libexec/${gameName}/
+    ${lib.optionalString (!(x11Mode || qtMode)) "install -Dm 555 util/dlb -t $out/libexec/${gameName}/"}
+  '';
+
+  desktopItems = map makeDesktopItem desktopItems;
+
+  meta = meta // {
+    platforms = if x11Mode then lib.platforms.linux else lib.platforms.unix;
+  };
+}
diff --git a/pkgs/games/nethack/jnethack.nix b/pkgs/games/nethack/jnethack.nix
new file mode 100644
index 000000000000..ab4cc1390e44
--- /dev/null
+++ b/pkgs/games/nethack/jnethack.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  fetchgit,
+  nkf,
+  callPackage,
+}:
+
+(callPackage ./generic.nix rec {
+  gameName = "jnethack";
+  version = "3.6.7-0.1";
+
+  src = fetchgit {
+    url = "http://scm.osdn.net/gitroot/jnethack/source.git";
+    rev = "3b3a9c4e25df60f9bce2ad09ce368410b4360e85";
+    hash = "sha256-yQZURMjz1FkYptwYgumV3gvab5l2WSJ7eLQcl+EdJGI=";
+  };
+
+  desktopItems = [
+    {
+      name = "JNetHack";
+      exec = gameName;
+      icon = gameName;
+      desktopName = "JNetHack";
+      comment = "JNetHack is a Japanese translation of NetHack";
+      categories = [
+        "Game"
+        "ActionGame"
+      ];
+    }
+  ];
+
+  meta = {
+    description = "Japanese translation of NetHack";
+    homepage = "https://jnethack.osdn.jp";
+    changelog = "https://osdn.net/projects/jnethack/scm/git/source/blobs/${src.rev}/ChangeLog.j";
+    downloadPage = "https://osdn.net/projects/jnethack/latest/releases/release";
+    license = "nethack";
+    mainProgram = "jnethack";
+    maintainers = with lib.maintainers; [ chayleaf ];
+  };
+}).overrideAttrs
+  (old: {
+    nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ nkf ];
+
+    configurePhase = ''
+      find . -type f | xargs -n1 nkf -e --overwrite
+      ${old.configurePhase}
+    '';
+  })
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c16d3533f94e..cb7f3e128dd0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16412,6 +16412,8 @@ with pkgs;
 
   nethack-x11 = callPackage ../games/nethack { x11Mode = true; };
 
+  jnethack = callPackage ../games/nethack/jnethack.nix { };
+
   nile = python3Packages.callPackage ../games/nile { };
 
   npush = callPackage ../games/npush { };
