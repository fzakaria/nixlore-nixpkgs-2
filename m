From: "Xinglu Chen" <public@yoctocell.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile: 2.2.7 -> 3.0.5
Date: Mon, 08 Mar 2021 13:54:29 +0000
Message-ID: <115419.patch.2abcb3c25d1a@nixpkgs.nixlore.dev>
In-Reply-To: <115419@nixpkgs.nixlore.dev>
References: <115419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115419/commits/2abcb3c25d1aeca1b5bf8683c4272548d5dd1ad6
X-GitHub-Login: yoctocell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I kept the 2.2 version because some libraries aren't (yet) available
for Guile 3.
---
 pkgs/development/interpreters/guile/2.2.nix   | 131 ++++++++++++
 .../interpreters/guile/default.nix            | 189 ++++++++++--------
 .../interpreters/guile/setup-hook-3.0.sh      |  19 ++
 3 files changed, 251 insertions(+), 88 deletions(-)
 create mode 100644 pkgs/development/interpreters/guile/2.2.nix
 create mode 100644 pkgs/development/interpreters/guile/setup-hook-3.0.sh

diff --git a/pkgs/development/interpreters/guile/2.2.nix b/pkgs/development/interpreters/guile/2.2.nix
new file mode 100644
index 000000000000..203a04a39a81
--- /dev/null
+++ b/pkgs/development/interpreters/guile/2.2.nix
@@ -0,0 +1,131 @@
+{ lib
+, stdenv
+, pkgsBuildBuild
+, buildPackages
+, fetchurl
+, makeWrapper
+, gawk
+, pkg-config
+, libffi
+, libtool
+, readline
+, gmp
+, boehmgc
+, libunistring
+, coverageAnalysis ? null
+, fetchpatch
+}:
+
+# Do either a coverage analysis build or a standard build.
+(if coverageAnalysis != null
+then coverageAnalysis
+else stdenv.mkDerivation)
+
+  (rec {
+    name = "guile-${version}";
+    version = "2.2.7";
+
+    src = fetchurl {
+      url = "mirror://gnu/guile/${name}.tar.xz";
+      sha256 = "013mydzhfswqci6xmyc1ajzd59pfbdak15i0b090nhr9bzm7dxyd";
+    };
+
+    outputs = [ "out" "dev" "info" ];
+    setOutputFlags = false; # $dev gets into the library otherwise
+
+    depsBuildBuild = [ buildPackages.stdenv.cc ]
+      ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform)
+      pkgsBuildBuild.guile;
+    nativeBuildInputs = [ makeWrapper gawk pkg-config ];
+    buildInputs = [ readline libtool libunistring libffi ];
+
+    propagatedBuildInputs = [
+      gmp
+      boehmgc
+
+      # XXX: These ones aren't normally needed here, but `libguile*.la' has '-l'
+      # flags for them without corresponding '-L' flags. Adding them here will add
+      # the needed `-L' flags.  As for why the `.la' file lacks the `-L' flags,
+      # see below.
+      libtool
+      libunistring
+    ];
+
+    # According to Bernhard M. Wiedemann <bwiedemann suse de> on
+    # #reproducible-builds on irc.oftc.net, (2020-01-29): they had to
+    # build Guile without parallel builds to make it reproducible.
+    #
+    # re: https://issues.guix.gnu.org/issue/20272
+    # re: https://build.opensuse.org/request/show/732638
+    enableParallelBuilding = false;
+
+    patches = [
+      ./eai_system.patch
+    ] ++ lib.optional (coverageAnalysis != null) ./gcov-file-name.patch
+    ++ lib.optional stdenv.isDarwin (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/gtk-osx/raw/52898977f165777ad9ef169f7d4818f2d4c9b731/patches/guile-clocktime.patch";
+      sha256 = "12wvwdna9j8795x59ldryv9d84c1j3qdk2iskw09306idfsis207";
+    });
+
+    # Explicitly link against libgcc_s, to work around the infamous
+    # "libgcc_s.so.1 must be installed for pthread_cancel to work".
+
+    # don't have "libgcc_s.so.1" on darwin
+    LDFLAGS = lib.optionalString
+      (!stdenv.isDarwin && !stdenv.hostPlatform.isStatic) "-lgcc_s";
+
+    configureFlags = [ "--with-libreadline-prefix=${readline.dev}" ]
+      ++ lib.optionals stdenv.isSunOS [
+      # Make sure the right <gmp.h> is found, and not the incompatible
+      # /usr/include/mp.h from OpenSolaris.  See
+      # <https://lists.gnu.org/archive/html/hydra-users/2012-08/msg00000.html>
+      # for details.
+      "--with-libgmp-prefix=${gmp.dev}"
+
+      # Same for these (?).
+      "--with-libunistring-prefix=${libunistring}"
+
+      # See below.
+      "--without-threads"
+    ];
+
+    postInstall = ''
+      wrapProgram $out/bin/guile-snarf --prefix PATH : "${gawk}/bin"
+    ''
+    # XXX: See http://thread.gmane.org/gmane.comp.lib.gnulib.bugs/18903 for
+    # why `--with-libunistring-prefix' and similar options coming from
+    # `AC_LIB_LINKFLAGS_BODY' don't work on NixOS/x86_64.
+    + ''
+      sed -i "$out/lib/pkgconfig/guile"-*.pc    \
+          -e "s|-lunistring|-L${libunistring}/lib -lunistring|g ;
+              s|^Cflags:\(.*\)$|Cflags: -I${libunistring}/include \1|g ;
+              s|-lltdl|-L${libtool.lib}/lib -lltdl|g ;
+              s|includedir=$out|includedir=$dev|g
+              "
+    '';
+
+    # make check doesn't work on darwin
+    # On Linuxes+Hydra the tests are flaky; feel free to investigate deeper.
+    doCheck = false;
+    doInstallCheck = doCheck;
+
+    setupHook = ./setup-hook-2.2.sh;
+
+    meta = {
+      description = "Embeddable Scheme implementation";
+      homepage = "https://www.gnu.org/software/guile/";
+      license = lib.licenses.lgpl3Plus;
+      maintainers = with lib.maintainers; [ ludo lovek323 vrthra ];
+      platforms = lib.platforms.all;
+
+      longDescription = ''
+        GNU Guile is an implementation of the Scheme programming language, with
+        support for many SRFIs, packaged for use in a wide variety of
+        environments.  In addition to implementing the R5RS Scheme standard
+        and a large subset of R6RS, Guile includes a module system, full access
+        to POSIX system calls, networking support, multiple threads, dynamic
+        linking, a foreign function call interface, and powerful string
+        processing.
+      '';
+    };
+  })
diff --git a/pkgs/development/interpreters/guile/default.nix b/pkgs/development/interpreters/guile/default.nix
index ed685682db66..0adb45f4b2b0 100644
--- a/pkgs/development/interpreters/guile/default.nix
+++ b/pkgs/development/interpreters/guile/default.nix
@@ -1,68 +1,81 @@
-{ lib, stdenv, pkgsBuildBuild, buildPackages
-, fetchurl, makeWrapper, gawk, pkg-config
-, libffi, libtool, readline, gmp, boehmgc, libunistring
+{ lib
+, stdenv
+, pkgsBuildBuild
+, buildPackages
+, fetchurl
+, makeWrapper
+, gawk
+, pkg-config
+, libffi
+, libtool
+, readline
+, gmp
+, boehmgc
+, libunistring
 , coverageAnalysis ? null
 , fetchpatch
 }:
 
 # Do either a coverage analysis build or a standard build.
 (if coverageAnalysis != null
- then coverageAnalysis
- else stdenv.mkDerivation)
-
-(rec {
-  name = "guile-${version}";
-  version = "2.2.7";
-
-  src = fetchurl {
-    url = "mirror://gnu/guile/${name}.tar.xz";
-    sha256 = "013mydzhfswqci6xmyc1ajzd59pfbdak15i0b090nhr9bzm7dxyd";
-  };
-
-  outputs = [ "out" "dev" "info" ];
-  setOutputFlags = false; # $dev gets into the library otherwise
-
-  depsBuildBuild = [ buildPackages.stdenv.cc ]
-    ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform)
-                           pkgsBuildBuild.guile;
-  nativeBuildInputs = [ makeWrapper gawk pkg-config ];
-  buildInputs = [ readline libtool libunistring libffi ];
-
-  propagatedBuildInputs = [
-    gmp boehmgc
-
-    # XXX: These ones aren't normally needed here, but `libguile*.la' has '-l'
-    # flags for them without corresponding '-L' flags. Adding them here will add
-    # the needed `-L' flags.  As for why the `.la' file lacks the `-L' flags,
-    # see below.
-    libtool libunistring
-  ];
-
-  # According to Bernhard M. Wiedemann <bwiedemann suse de> on
-  # #reproducible-builds on irc.oftc.net, (2020-01-29): they had to
-  # build Guile without parallel builds to make it reproducible.
-  #
-  # re: https://issues.guix.gnu.org/issue/20272
-  # re: https://build.opensuse.org/request/show/732638
-  enableParallelBuilding = false;
-
-  patches = [
-    ./eai_system.patch
-  ] ++ lib.optional (coverageAnalysis != null) ./gcov-file-name.patch
+then coverageAnalysis
+else stdenv.mkDerivation)
+
+  (rec {
+    pname = "guile";
+    version = "3.0.5";
+
+    src = fetchurl {
+      url = "mirror://gnu/guile/${pname}-${version}.tar.xz";
+      sha256 = "sha256-LXb7Aj0jZhJqX6wEcE+b2EOEa4DMy6baXXUjGLAzUPE=";
+    };
+
+    outputs = [ "out" "dev" "info" ];
+    setOutputFlags = false; # $dev gets into the library otherwise
+
+    depsBuildBuild = [ buildPackages.stdenv.cc ]
+      ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform)
+      pkgsBuildBuild.guile;
+    nativeBuildInputs = [ makeWrapper gawk pkg-config ];
+    buildInputs = [ readline libtool libunistring libffi ];
+
+    propagatedBuildInputs = [
+      gmp
+      boehmgc
+
+      # XXX: These ones aren't normally needed here, but `libguile*.la' has '-l'
+      # flags for them without corresponding '-L' flags. Adding them here will add
+      # the needed `-L' flags.  As for why the `.la' file lacks the `-L' flags,
+      # see below.
+      libtool
+      libunistring
+    ];
+
+    # According to Bernhard M. Wiedemann <bwiedemann suse de> on
+    # #reproducible-builds on irc.oftc.net, (2020-01-29): they had to
+    # build Guile without parallel builds to make it reproducible.
+    #
+    # re: https://issues.guix.gnu.org/issue/20272
+    # re: https://build.opensuse.org/request/show/732638
+    enableParallelBuilding = false;
+
+    patches = [
+      ./eai_system.patch
+    ] ++ lib.optional (coverageAnalysis != null) ./gcov-file-name.patch
     ++ lib.optional stdenv.isDarwin (fetchpatch {
       url = "https://gitlab.gnome.org/GNOME/gtk-osx/raw/52898977f165777ad9ef169f7d4818f2d4c9b731/patches/guile-clocktime.patch";
       sha256 = "12wvwdna9j8795x59ldryv9d84c1j3qdk2iskw09306idfsis207";
     });
 
-  # Explicitly link against libgcc_s, to work around the infamous
-  # "libgcc_s.so.1 must be installed for pthread_cancel to work".
+    # Explicitly link against libgcc_s, to work around the infamous
+    # "libgcc_s.so.1 must be installed for pthread_cancel to work".
 
-  # don't have "libgcc_s.so.1" on darwin
-  LDFLAGS = lib.optionalString
-    (!stdenv.isDarwin && !stdenv.hostPlatform.isStatic) "-lgcc_s";
+    # don't have "libgcc_s.so.1" on darwin
+    LDFLAGS = lib.optionalString
+      (!stdenv.isDarwin && !stdenv.hostPlatform.isStatic) "-lgcc_s";
 
-  configureFlags = [ "--with-libreadline-prefix=${readline.dev}" ]
-    ++ lib.optionals stdenv.isSunOS [
+    configureFlags = [ "--with-libreadline-prefix=${readline.dev}" ]
+      ++ lib.optionals stdenv.isSunOS [
       # Make sure the right <gmp.h> is found, and not the incompatible
       # /usr/include/mp.h from OpenSolaris.  See
       # <https://lists.gnu.org/archive/html/hydra-users/2012-08/msg00000.html>
@@ -76,43 +89,43 @@
       "--without-threads"
     ];
 
-  postInstall = ''
-    wrapProgram $out/bin/guile-snarf --prefix PATH : "${gawk}/bin"
-  ''
+    postInstall = ''
+      wrapProgram $out/bin/guile-snarf --prefix PATH : "${gawk}/bin"
+    ''
     # XXX: See http://thread.gmane.org/gmane.comp.lib.gnulib.bugs/18903 for
     # why `--with-libunistring-prefix' and similar options coming from
     # `AC_LIB_LINKFLAGS_BODY' don't work on NixOS/x86_64.
-  + ''
-    sed -i "$out/lib/pkgconfig/guile"-*.pc    \
-        -e "s|-lunistring|-L${libunistring}/lib -lunistring|g ;
-            s|^Cflags:\(.*\)$|Cflags: -I${libunistring}/include \1|g ;
-            s|-lltdl|-L${libtool.lib}/lib -lltdl|g ;
-            s|includedir=$out|includedir=$dev|g
-            "
-  '';
-
-  # make check doesn't work on darwin
-  # On Linuxes+Hydra the tests are flaky; feel free to investigate deeper.
-  doCheck = false;
-  doInstallCheck = doCheck;
-
-  setupHook = ./setup-hook-2.2.sh;
-
-  meta = {
-    description = "Embeddable Scheme implementation";
-    homepage    = "https://www.gnu.org/software/guile/";
-    license     = lib.licenses.lgpl3Plus;
-    maintainers = with lib.maintainers; [ ludo lovek323 vrthra ];
-    platforms   = lib.platforms.all;
-
-    longDescription = ''
-      GNU Guile is an implementation of the Scheme programming language, with
-      support for many SRFIs, packaged for use in a wide variety of
-      environments.  In addition to implementing the R5RS Scheme standard
-      and a large subset of R6RS, Guile includes a module system, full access
-      to POSIX system calls, networking support, multiple threads, dynamic
-      linking, a foreign function call interface, and powerful string
-      processing.
+    + ''
+      substituteInPlace "$out/lib/pkgconfig/guile-3.0.pc" \
+        --replace "-lunistring" "-L${libunistring}/lib -lunistring" \
+        --replace "^Cflags:\(.*\)$" "Cflags: -I${libunistring}/include \1" \
+        --replace "-lltdl" "-L${libtool.lib}/lib -lltdl" \
+        --replace "includedir=$out" "includedir=$dev"
+
     '';
-  };
-})
+
+    # make check doesn't work on darwin
+    # On Linuxes+Hydra the tests are flaky; feel free to investigate deeper.
+    doCheck = false;
+    doInstallCheck = doCheck;
+
+    setupHook = ./setup-hook-3.0.sh;
+
+    meta = with lib; {
+      description = "Embeddable Scheme implementation";
+      homepage = "https://www.gnu.org/software/guile/";
+      license = licenses.lgpl3Plus;
+      maintainers = with maintainers; [ ludo lovek323 vrthra ];
+      platforms = platforms.all;
+
+      longDescription = ''
+        GNU Guile is an implementation of the Scheme programming language, with
+        support for many SRFIs, packaged for use in a wide variety of
+        environments.  In addition to implementing the R5RS Scheme standard
+        and a large subset of R6RS, Guile includes a module system, full access
+        to POSIX system calls, networking support, multiple threads, dynamic
+        linking, a foreign function call interface, and powerful string
+        processing.
+      '';
+    };
+  })
diff --git a/pkgs/development/interpreters/guile/setup-hook-3.0.sh b/pkgs/development/interpreters/guile/setup-hook-3.0.sh
new file mode 100644
index 000000000000..e13ec2767fd4
--- /dev/null
+++ b/pkgs/development/interpreters/guile/setup-hook-3.0.sh
@@ -0,0 +1,19 @@
+addGuileLibPath () {
+    if test -d "$1/share/guile/site/3.0"; then
+        export GUILE_LOAD_PATH="${GUILE_LOAD_PATH-}${GUILE_LOAD_PATH:+:}$1/share/guile/site/3.0"
+        export GUILE_LOAD_COMPILED_PATH="${GUILE_LOAD_COMPILED_PATH-}${GUILE_LOAD_COMPILED_PATH:+:}$1/share/guile/site/3.0"
+    elif test -d "$1/share/guile/site"; then
+        export GUILE_LOAD_PATH="${GUILE_LOAD_PATH-}${GUILE_LOAD_PATH:+:}$1/share/guile/site"
+        export GUILE_LOAD_COMPILED_PATH="${GUILE_LOAD_COMPILED_PATH-}${GUILE_LOAD_COMPILED_PATH:+:}$1/share/guile/site"
+    fi
+
+    if test -d "$1/lib/guile/3.0/ccache"; then
+        export GUILE_LOAD_COMPILED_PATH="${GUILE_LOAD_COMPILED_PATH-}${GUILE_LOAD_COMPILED_PATH:+:}$1/lib/guile/3.0/ccache"
+    fi
+
+    if test -d "$1/lib/guile/3.0/site-ccache"; then
+        export GUILE_LOAD_COMPILED_PATH="${GUILE_LOAD_COMPILED_PATH-}${GUILE_LOAD_COMPILED_PATH:+:}$1/lib/guile/3.0/site-ccache"
+    fi
+}
+
+addEnvHooks "$hostOffset" addGuileLibPath
