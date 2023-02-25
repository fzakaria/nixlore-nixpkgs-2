From: "Hideaki Kawai" <kayhide@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] togl: init at 2.0
Date: Sat, 25 Feb 2023 12:36:53 +0000
Message-ID: <218239.patch.33176d76c96e@nixpkgs.nixlore.dev>
In-Reply-To: <218239@nixpkgs.nixlore.dev>
References: <218239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218239/commits/33176d76c96e4df679392b080202374a2059c7d1
X-GitHub-Login: kayhide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/chemistry/xcrysden/default.nix    | 33 +------------
 pkgs/development/libraries/togl/default.nix   | 48 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 51 insertions(+), 32 deletions(-)
 create mode 100644 pkgs/development/libraries/togl/default.nix

diff --git a/pkgs/applications/science/chemistry/xcrysden/default.nix b/pkgs/applications/science/chemistry/xcrysden/default.nix
index 9457a9b1b1f1..39c17a89c73c 100644
--- a/pkgs/applications/science/chemistry/xcrysden/default.nix
+++ b/pkgs/applications/science/chemistry/xcrysden/default.nix
@@ -7,6 +7,7 @@
 , libGLU
 , tcl
 , tk
+, togl
 , util-linux
 , libXmu
 }:
@@ -21,38 +22,6 @@ let
     };
   };
 
-  togl = tcl.mkTclDerivation rec {
-    pname = "togl";
-    version = "2.0";
-
-    src = fetchurl {
-      url = "https://sourceforge.net/projects/togl/files/Togl/${version}/Togl${version}-src.tar.gz";
-      sha256 = "sha256-t9SpC7rTrKYY1QXumef9j7BMgp9jIx3aI2D1V7o/dhA=";
-    };
-
-    postPatch = ''
-      sed -i "s|\".*/generic/tclInt.h\"|\"${tcl}/include/tclInt.h\"|" configure
-      sed -i "s|\".*/generic/tkInt.h\"|\"${tk.dev}/include/tkInt.h\"|" configure
-    '';
-
-    configureFlags = [
-      "--with-tcl=${tcl}/lib"
-      "--with-tk=${tk}/lib"
-    ];
-
-    buildInputs = [
-      tcl
-      tk.dev
-      libGL
-      xorg.libX11
-      xorg.libXmu
-    ];
-
-    postInstall = ''
-      ln -s $out/lib/Togl2.0/libTogl2.0.so $out/lib/libTogl.so
-    '';
-  };
-
 in
 
 
diff --git a/pkgs/development/libraries/togl/default.nix b/pkgs/development/libraries/togl/default.nix
new file mode 100644
index 000000000000..595d7e041933
--- /dev/null
+++ b/pkgs/development/libraries/togl/default.nix
@@ -0,0 +1,48 @@
+{ lib
+, fetchurl
+, libGL
+, tcl
+, tk
+, libX11
+, libXmu
+}:
+
+tcl.mkTclDerivation rec {
+  pname = "togl";
+  version = "2.0";
+
+  src = fetchurl {
+    url = "mirror://sourceforge.net/projects/togl/files/Togl/${version}/Togl${version}-src.tar.gz";
+    sha256 = "sha256-t9SpC7rTrKYY1QXumef9j7BMgp9jIx3aI2D1V7o/dhA=";
+  };
+
+  postPatch = ''
+    sed -i "s|\".*/generic/tclInt.h\"|\"${tcl}/include/tclInt.h\"|" configure
+    sed -i "s|\".*/generic/tkInt.h\"|\"${tk.dev}/include/tkInt.h\"|" configure
+  '';
+
+  configureFlags = [
+    "--with-tcl=${tcl}/lib"
+    "--with-tk=${tk}/lib"
+  ];
+
+  buildInputs = [
+    tcl
+    tk.dev
+    libGL
+    libX11
+    libXmu
+  ];
+
+  postInstall = ''
+    ln -s $out/lib/Togl2.0/libTogl2.0.so $out/lib/libTogl.so
+  '';
+
+  meta = with lib; {
+    description = "Tk widget for OpenGL rendering";
+    homepage = "https://togl.sourceforge.net/";
+    license = licenses.tcltk;
+    maintainers = with maintainers; [ kayhide ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 74e7dbe421f9..d1c5d0d8ac7d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23133,6 +23133,8 @@ with pkgs;
 
   taco = callPackage ../development/libraries/taco { };
 
+  togl = callPackage ../development/libraries/togl { };
+
   ## libGL/libGLU/Mesa stuff
 
   # Default libGL implementation, should provide headers and
