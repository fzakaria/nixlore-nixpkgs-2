From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] guile 2.0: rename and reformat
Date: Fri, 06 Aug 2021 06:07:21 +0000
Message-ID: <132856.patch.3e208d78c7bc@nixpkgs.nixlore.dev>
In-Reply-To: <132856@nixpkgs.nixlore.dev>
References: <132856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132856/commits/3e208d78c7bc1986cf0a8f298a5e62faea16b091
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/guile/2.0.nix | 175 ++++++++++++--------
 1 file changed, 104 insertions(+), 71 deletions(-)

diff --git a/pkgs/development/interpreters/guile/2.0.nix b/pkgs/development/interpreters/guile/2.0.nix
index b93ec556cd43..84b919165a1f 100644
--- a/pkgs/development/interpreters/guile/2.0.nix
+++ b/pkgs/development/interpreters/guile/2.0.nix
@@ -1,7 +1,19 @@
-{ lib, stdenv, pkgsBuildBuild, buildPackages
-, fetchpatch, fetchurl, makeWrapper, gawk, pkg-config
-, libffi, libtool, readline, gmp, boehmgc, libunistring
+{ lib
+, stdenv
+, fetchurl
+, fetchpatch
+, boehmgc
+, buildPackages
 , coverageAnalysis ? null
+, gawk
+, gmp
+, libffi
+, libtool
+, libunistring
+, makeWrapper
+, pkg-config
+, pkgsBuildBuild
+, readline
 }:
 
 # Do either a coverage analysis build or a standard build.
@@ -9,62 +21,84 @@
  then coverageAnalysis
  else stdenv.mkDerivation)
 
-(rec {
-  name = "guile-2.0.13";
+  (rec {
+    pname = "guile";
+    version = "2.0.13";
 
-  src = fetchurl {
-    url = "mirror://gnu/guile/${name}.tar.xz";
-    sha256 = "12yqkr974y91ylgw6jnmci2v90i90s7h9vxa4zk0sai8vjnz4i1p";
-  };
+    src = fetchurl {
+      url = "mirror://gnu/${pname}/${pname}-${version}.tar.xz";
+      sha256 = "12yqkr974y91ylgw6jnmci2v90i90s7h9vxa4zk0sai8vjnz4i1p";
+    };
 
-  outputs = [ "out" "dev" "info" ];
-  setOutputFlags = false; # $dev gets into the library otherwise
+    outputs = [ "out" "dev" "info" ];
+    setOutputFlags = false; # $dev gets into the library otherwise
 
-  depsBuildBuild = [ buildPackages.stdenv.cc ]
+    depsBuildBuild = [
+      buildPackages.stdenv.cc
+    ]
     ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform)
-                           pkgsBuildBuild.guile_2_0;
-  nativeBuildInputs = [ makeWrapper gawk pkg-config ];
-  buildInputs = [ readline libtool libunistring libffi ];
+      pkgsBuildBuild.guile_2_0;
 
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
-  enableParallelBuilding = true;
+    nativeBuildInputs = [
+      makeWrapper
+      gawk
+      pkg-config
+    ];
+    buildInputs = [
+      readline
+      libtool
+      libunistring
+      libffi
+    ];
+    propagatedBuildInputs = [
+      boehmgc
+      gmp
+
+      # These ones aren't normally needed here, but `libguile*.la' has '-l'
+      # flags for them without corresponding '-L' flags. Adding them here will
+      # add the needed `-L' flags.  As for why the `.la' file lacks the `-L'
+      # flags, see below.
+      libtool
+      libunistring
+    ];
 
-  patches = [ ./disable-gc-sensitive-tests.patch ./eai_system.patch ./clang.patch
-    (fetchpatch {
+    enableParallelBuilding = true;
+
+    patches = [
+      # Small fixes to Clang compiler
+      ./clang.patch
+      # Self-explanatory
+      ./disable-gc-sensitive-tests.patch
+      # Read the header of the patch to more info
+      ./eai_system.patch
+      # RISC-V endianness
+      ./riscv.patch
       # Fixes stability issues with 00-repl-server.test
-      url = "https://git.savannah.gnu.org/cgit/guile.git/patch/?id=2fbde7f02adb8c6585e9baf6e293ee49cd23d4c4";
-      sha256 = "0p6c1lmw1iniq03z7x5m65kg3lq543kgvdb4nrxsaxjqf3zhl77v";
-    })
-    ./riscv.patch
-  ] ++
+      (fetchpatch {
+        url = "https://git.savannah.gnu.org/cgit/guile.git/patch/?id=2fbde7f02adb8c6585e9baf6e293ee49cd23d4c4";
+        sha256 = "0p6c1lmw1iniq03z7x5m65kg3lq543kgvdb4nrxsaxjqf3zhl77v";
+      })] ++
     (lib.optional (coverageAnalysis != null) ./gcov-file-name.patch)
     ++ lib.optionals stdenv.isDarwin [
+      ./filter-mkostemp-darwin.patch
       (fetchpatch {
         url = "https://gitlab.gnome.org/GNOME/gtk-osx/raw/52898977f165777ad9ef169f7d4818f2d4c9b731/patches/guile-clocktime.patch";
         sha256 = "12wvwdna9j8795x59ldryv9d84c1j3qdk2iskw09306idfsis207";
       })
-      ./filter-mkostemp-darwin.patch
     ];
 
-  # Explicitly link against libgcc_s, to work around the infamous
-  # "libgcc_s.so.1 must be installed for pthread_cancel to work".
+    # Explicitly link against libgcc_s, to work around the infamous
+    # "libgcc_s.so.1 must be installed for pthread_cancel to work".
 
-  # don't have "libgcc_s.so.1" on darwin
-  LDFLAGS = lib.optionalString (!stdenv.isDarwin && !stdenv.hostPlatform.isMusl) "-lgcc_s";
+    # don't have "libgcc_s.so.1" on darwin
+    LDFLAGS = lib.optionalString (!stdenv.isDarwin && !stdenv.hostPlatform.isMusl) "-lgcc_s";
 
-  configureFlags = [ "--with-libreadline-prefix" ]
+    configureFlags = [
+      "--with-libreadline-prefix"
+    ]
     ++ lib.optionals stdenv.isSunOS [
       # Make sure the right <gmp.h> is found, and not the incompatible
-      # /usr/include/mp.h from OpenSolaris.  See
+      # /usr/include/mp.h from OpenSolaris. See
       # <https://lists.gnu.org/archive/html/hydra-users/2012-08/msg00000.html>
       # for details.
       "--with-libgmp-prefix=${gmp.dev}"
@@ -77,46 +111,45 @@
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
+    + ''
     sed -i "$out/lib/pkgconfig/guile"-*.pc    \
         -e "s|-lunistring|-L${libunistring}/lib -lunistring|g ;
             s|^Cflags:\(.*\)$|Cflags: -I${libunistring}/include \1|g ;
             s|-lltdl|-L${libtool.lib}/lib -lltdl|g ;
             s|includedir=$out|includedir=$dev|g
             "
-  '';
-
-  # make check doesn't work on darwin
-  # On Linuxes+Hydra the tests are flaky; feel free to investigate deeper.
-  doCheck = false;
-  doInstallCheck = doCheck;
-
-  setupHook = ./setup-hook-2.0.sh;
-
-  meta = {
-    description = "Embeddable Scheme implementation";
-    homepage    = "https://www.gnu.org/software/guile/";
-    license     = lib.licenses.lgpl3Plus;
-    maintainers = with lib.maintainers; [ ludo lovek323 ];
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
-    '';
-  };
-})
+   '';
+
+    # make check doesn't work on darwin
+    # On Linuxes+Hydra the tests are flaky; feel free to investigate deeper.
+    doCheck = false;
+    doInstallCheck = doCheck;
+
+    setupHook = ./setup-hook-2.0.sh;
+
+    meta = with lib; {
+      homepage = "https://www.gnu.org/software/guile/";
+      description = "Embeddable Scheme implementation";
+      longDescription = ''
+        GNU Guile is an implementation of the Scheme programming language, with
+        support for many SRFIs, packaged for use in a wide variety of
+        environments.  In addition to implementing the R5RS Scheme standard and
+        a large subset of R6RS, Guile includes a module system, full access to
+        POSIX system calls, networking support, multiple threads, dynamic
+        linking, a foreign function call interface, and powerful string
+        processing.
+      '';
+      license = licenses.lgpl3Plus;
+      maintainers = with maintainers; [ ludo lovek323 vrthra ];
+      platforms = platforms.all;
+    };
+  })
 
 //
 
