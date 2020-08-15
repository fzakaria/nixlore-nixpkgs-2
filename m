From: "Marc Weber" <marco-oweber@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] 3dslicer binary
Date: Sat, 15 Aug 2020 17:29:47 +0000
Message-ID: <95514.patch.283235014fa6@nixpkgs.nixlore.dev>
In-Reply-To: <95514@nixpkgs.nixlore.dev>
References: <95514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95514/commits/283235014fa6075016f3e2ef12dd1a72f3598321
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

using binary version because compiling from source is much more
effort to maintain because the build scripts  use git and download files
themselves etc.
---
 .../misc/3dslicer-binary/default.nix          | 61 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/applications/misc/3dslicer-binary/default.nix

diff --git a/pkgs/applications/misc/3dslicer-binary/default.nix b/pkgs/applications/misc/3dslicer-binary/default.nix
new file mode 100644
index 000000000000..3cd8412e24ac
--- /dev/null
+++ b/pkgs/applications/misc/3dslicer-binary/default.nix
@@ -0,0 +1,61 @@
+{stdenv, pkgs}:
+/*
+The source distribution uses cmake and seems to depend on some downloads and
+git repositories thus might be quite some work to package and update.
+Thus using binaries for now.
+*/
+
+stdenv.mkDerivation rec {
+
+  name = "slicer-binary-4.10.2";
+
+  src = pkgs.fetchurl {
+    name = "Slicer-4.10.2-linux-amd64.tar.gz";
+    url = http://slicer.kitware.com/midas3/download?bitstream=1023242;
+    sha256 = "1x92120v055qjs6yapjjpcp9wp4ajd9qpgdzgqbnk1j2c8nl5c31";
+  };
+
+  libPath = stdenv.lib.makeLibraryPath (
+    [
+      pkgs.stdenv.cc.cc
+      pkgs.pkgs.xorg.libX11
+      pkgs.zlib pkgs.libxml2 pkgs.cups pkgs.pango pkgs.atk pkgs.gtk2 pkgs.glib pkgs.gdk-pixbuf
+      pkgs.zlib pkgs.bzip2 pkgs.sqlite
+    ] 
+    ++ ( with pkgs.qt5; [qtbase qtsvg qtwebengine qtscript qtxmlpatterns])
+  );
+
+
+  buildInputs = 
+    [
+      pkgs.gcc-unwrapped
+      pkgs.autoPatchelfHook
+
+      pkgs.stdenv.cc.cc
+      pkgs.xorg.libX11
+      pkgs.zlib pkgs.libxml2 pkgs.cups pkgs.pango pkgs.atk pkgs.gtk2 pkgs.glib pkgs.gdk-pixbuf
+      pkgs.zlib pkgs.bzip2 pkgs.sqlite
+      pkgs.xorg.libXt
+      pkgs.libGLU
+
+      pkgs.mysql56
+      pkgs.postgresql.lib
+    ] 
+    ++ ( with pkgs.qt5; [qtbase qtsvg qtwebengine qtscript qtxmlpatterns]);
+
+  meta = with stdenv.lib; {
+    description = "";
+    license = licenses.bsd3; # like.
+    # https://github.com/Slicer/Slicer/blob/master/License.txt
+    # The 3D Slicer license below is a BSD style license, with extensions
+    # to cover contributions and other issues specific to 3D Slicer.
+    maintainers = [ ];
+    platforms = [ "x86_64-linux" ];
+  };
+
+  installPhase = ''
+    mkdir -p $out
+    mv * $out
+    echo interpreter is $(cat $NIX_CC/nix-support/dynamic-linker)
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2610816fb631..a24b0f59b557 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19082,6 +19082,8 @@ in
     patches = config."2bwm".patches or [];
   };
 
+  _3dslicerBinary = callPackage ../applications/misc/3dslicer-binary { };
+
   a2jmidid = callPackage ../applications/audio/a2jmidid { };
 
   aacgain = callPackage ../applications/audio/aacgain { };
