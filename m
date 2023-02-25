From: "Hideaki Kawai" <kayhide@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] xcrysden: init at 1.6.2
Date: Sat, 25 Feb 2023 12:36:52 +0000
Message-ID: <218239.patch.153e5f04decb@nixpkgs.nixlore.dev>
In-Reply-To: <218239@nixpkgs.nixlore.dev>
References: <218239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218239/commits/153e5f04decbbc9f6012caac5786de71c67c6ad0
X-GitHub-Login: kayhide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/chemistry/xcrysden/default.nix    | 100 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 2 files changed, 102 insertions(+)
 create mode 100644 pkgs/applications/science/chemistry/xcrysden/default.nix

diff --git a/pkgs/applications/science/chemistry/xcrysden/default.nix b/pkgs/applications/science/chemistry/xcrysden/default.nix
new file mode 100644
index 000000000000..9457a9b1b1f1
--- /dev/null
+++ b/pkgs/applications/science/chemistry/xcrysden/default.nix
@@ -0,0 +1,100 @@
+{ lib
+, fetchurl
+, fftw
+, gcc8Stdenv
+, gfortran
+, libGL
+, libGLU
+, tcl
+, tk
+, util-linux
+, libXmu
+}:
+
+let
+  bwidget = rec {
+    ver = "1.9.13";
+    tgz = "bwidget-${ver}.tar.gz";
+    src = fetchurl {
+      url = "mirror://sourceforge.net/projects/tcllib/files/BWidget/${ver}/${tgz}";
+      sha256 = "sha256-dtj0IoDnFgJCGG0SQ3lJgw6r1QCabBT059ug9mFAOoE=";
+    };
+  };
+
+  togl = tcl.mkTclDerivation rec {
+    pname = "togl";
+    version = "2.0";
+
+    src = fetchurl {
+      url = "https://sourceforge.net/projects/togl/files/Togl/${version}/Togl${version}-src.tar.gz";
+      sha256 = "sha256-t9SpC7rTrKYY1QXumef9j7BMgp9jIx3aI2D1V7o/dhA=";
+    };
+
+    postPatch = ''
+      sed -i "s|\".*/generic/tclInt.h\"|\"${tcl}/include/tclInt.h\"|" configure
+      sed -i "s|\".*/generic/tkInt.h\"|\"${tk.dev}/include/tkInt.h\"|" configure
+    '';
+
+    configureFlags = [
+      "--with-tcl=${tcl}/lib"
+      "--with-tk=${tk}/lib"
+    ];
+
+    buildInputs = [
+      tcl
+      tk.dev
+      libGL
+      xorg.libX11
+      xorg.libXmu
+    ];
+
+    postInstall = ''
+      ln -s $out/lib/Togl2.0/libTogl2.0.so $out/lib/libTogl.so
+    '';
+  };
+
+in
+
+
+gcc8Stdenv.mkDerivation rec {
+  pname = "xcrysden";
+  version = "1.6.2";
+
+  src = fetchurl {
+    url = "http://www.xcrysden.org/download/xcrysden-${version}.tar.gz";
+    sha256 = "sha256-gRc27lmL7BpbQn/RDk4GOjDdfK2ulqQ6ULNs6QpPUD8=";
+  };
+
+  buildInputs = [
+    fftw
+    gfortran
+    libGL
+    libGLU
+    tcl
+    tk.dev
+    togl
+    libXmu
+  ];
+
+  configurePhase = ''
+    # `bwidget` source code is required to build xcrysden.
+    # If it is not existing, the build script tries to download it and fails.
+    cp ${bwidget.src} external/src/${bwidget.tgz}
+
+    cp system/Make.sys-shared Make.sys
+  '';
+
+  buildPhase = ''
+    make all
+  '';
+
+  makeFlags = [ "prefix=$(out)" ];
+
+  meta = with lib; {
+    description = "Crystalline and molecular structure visualisation program";
+    homepage = "http://www.xcrysden.org/";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ kayhide ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 25c408635a47..74e7dbe421f9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37723,6 +37723,8 @@ with pkgs;
 
   wxmacmolplt = callPackage ../applications/science/chemistry/wxmacmolplt { };
 
+  xcrysden = callPackage ../applications/science/chemistry/xcrysden { };
+
   ### SCIENCE/GEOMETRY
 
   antiprism = callPackage ../applications/science/geometry/antiprism { };
