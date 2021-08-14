From: "Tobias Fischbach" <netforce-explorer-dev@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] Grace is a WYSIWYG 2D plotting tool for the X Window System and M*tif. - all-packages.nix: add grace - default.nix: build instructions for grace
Date: Sat, 14 Aug 2021 19:06:28 +0000
Message-ID: <134067.patch.d465fa7e0a5c@nixpkgs.nixlore.dev>
In-Reply-To: <134067@nixpkgs.nixlore.dev>
References: <134067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134067/commits/d465fa7e0a5cc5d4ab93de87dab110e36e0be2f5
X-GitHub-Login: NetForceExplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/grace/default.nix | 85 +++++++++++++--------------
 pkgs/top-level/all-packages.nix       |  4 +-
 2 files changed, 42 insertions(+), 47 deletions(-)

diff --git a/pkgs/tools/graphics/grace/default.nix b/pkgs/tools/graphics/grace/default.nix
index 781684d574fb..97acf554b4f8 100644
--- a/pkgs/tools/graphics/grace/default.nix
+++ b/pkgs/tools/graphics/grace/default.nix
@@ -1,5 +1,5 @@
 { lib
-, gccStdenv
+, stdenv
 , fetchurl
 , coreutils
 , motif
@@ -17,58 +17,53 @@
 }:
 
 stdenv.mkDerivation rec {
-    pname = "grace";
-    version = "5.1.25";
-    src = fetchurl {
-        url = "ftp://ftp.fu-berlin.de/unix/graphics/grace/src/grace5/grace-5.1.25.tar.gz";
-        sha256 = "751ab9917ed0f6232073c193aba74046037e185d73b77bab0f5af3e3ff1da2ac";
-    };
+  pname = "grace";
+  version = "5.1.25";
+  src = fetchurl {
+    url = "ftp://ftp.fu-berlin.de/unix/graphics/grace/src/grace5/grace-${version}.tar.gz";
+    sha256 = "751ab9917ed0f6232073c193aba74046037e185d73b77bab0f5af3e3ff1da2ac";
+  };
 
-    buildInputs = [
-      coreutils
-      motif
-      fftw
-      netcdf
-      libpng
-      libjpeg_original
-      libX11
-      libSM
-      libXext
-      libXmu
-      libXp
-      libXpm
-      libXt
-    ];
+  buildInputs = [
+    coreutils
+    motif
+    fftw
+    netcdf
+    libpng
+    libjpeg_original
+    libX11
+    libSM
+    libXext
+    libXmu
+    libXp
+    libXpm
+    libXt
+  ];
 
-    configurePhase = ''
-        ./configure --enable-grace-home=$out \
-                    --prefix=$out \
-                    --disable-debug \
-                    --with-bundled-t1lib=yes
-    '';
+  enableParallelBuilding = true;
 
-    buildPhase = ''
-        NIX_CFLAGS_COMPILE="-Wno-implicit-function-declaration -Wno-format-security $NIX_CFLAGS_COMPILE"
+  NIX_CFLAGS_COMPILE = [ "-Wno-format-security" ]
+    ++ lib.optionals stdenv.cc.isClang
+    [ "-Wno-implicit-function-declaration" "-O1" ];
 
-        make -j $(nproc)
-        make install
-    '';
+  configureFlags = [
+    "--disable-debug"
+    "--with-bundled-t1lib=yes"
+  ];
 
-    meta = with lib; {
-      homepage = "https://plasma-gate.weizmann.ac.il/Grace/";
-      description = "Grace is a WYSIWYG 2D plotting tool for the X Window System and M*tif. Grace is a descendant of ACE/gr, also known as Xmgr, and runs on practically any version of Unix-like OS.";
-    platforms = platforms.linux ++ platforms.darwin;
-    license = licenses.gpl2Only;
-      # GNU GENERAL PUBLIC LICENSE
+  preConfigure = ''
+    configureFlags="$configureFlags --enable-grace-home=$out"
+  '';
 
-      # Version 2, June 1991
+  meta = with lib; {
+    homepage = "https://plasma-gate.weizmann.ac.il/Grace/";
 
-      # Copyright (C) 1989, 1991 Free Software Foundation, Inc.
-      # 59 Temple Place - Suite 330, Boston, MA  02111-1307, USA
+    description = "Grace is a WYSIWYG 2D plotting tool.";
+    longDescription = "Grace is a WYSIWYG 2D plotting tool for the X Window System and M*tif. Grace is a descendant of ACE/gr, also known as Xmgr, and runs on practically any version of Unix-like OS.";
+
+    platforms = platforms.linux ++ platforms.darwin;
+    license = licenses.gpl2Only;
 
-      # Everyone is permitted to copy and distribute verbatim copies
-      # of this license document, but changing it is not allowed.
-    };
     maintainers = with maintainers; [ netforceexplorer ];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 89f2e83901e6..00cfde56f580 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19791,10 +19791,10 @@ with pkgs;
 
   gobgpd = callPackage ../servers/misc/gobgpd { };
 
-  graph-cli = callPackage ../tools/graphics/graph-cli { };
-
   grace = callPackage ../tools/graphics/grace { };
 
+  graph-cli = callPackage ../tools/graphics/graph-cli { };
+
   h2o = callPackage ../servers/http/h2o { };
 
   haka = callPackage ../tools/security/haka { };
