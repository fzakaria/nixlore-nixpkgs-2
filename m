From: =?utf-8?q?C=C3=A9sar_Gallego_Rodr=C3=ADguez?= <gallego.cesar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jtdx: init at 159
Date: Tue, 23 Aug 2022 11:14:39 +0000
Message-ID: <188003.patch.300da0e8684b@nixpkgs.nixlore.dev>
In-Reply-To: <188003@nixpkgs.nixlore.dev>
References: <188003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188003/commits/300da0e8684b0fd32716343db5875c453187953c
X-GitHub-Login: CesarGallego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++
 pkgs/applications/radio/jtdx/default.nix      | 44 ++++++++++
 .../libraries/jtdxhamlib/default.nix          | 81 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +
 4 files changed, 135 insertions(+)
 create mode 100644 pkgs/applications/radio/jtdx/default.nix
 create mode 100644 pkgs/development/libraries/jtdxhamlib/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6e677fe04b7d..18ffd20fa2d0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2177,6 +2177,12 @@
     githubId = 543423;
     name = "Alex Wied";
   };
+  CesarGallego = {
+    email = "gallego.cesar@gmail.com";
+    github = "CesarGallego";
+    githubId = 7999138;
+    name = "César Gallego Rodríguez";
+  };
   cfhammill = {
     email = "cfhammill@gmail.com";
     github = "cfhammill";
diff --git a/pkgs/applications/radio/jtdx/default.nix b/pkgs/applications/radio/jtdx/default.nix
new file mode 100644
index 000000000000..a014d4affb61
--- /dev/null
+++ b/pkgs/applications/radio/jtdx/default.nix
@@ -0,0 +1,44 @@
+{ lib, stdenv, fetchFromGitHub, asciidoc, asciidoctor, autoconf, automake, cmake,
+  docbook_xsl, fftw, fftwFloat, gfortran, libtool, libusb1, qtbase,
+  qtmultimedia, qtserialport, qttools, boost, texinfo, wrapQtAppsHook, jtdxhamlib, libsForQt5 }:
+
+stdenv.mkDerivation rec {
+  pname = "jtdx";
+  version = "2.2.159";
+
+  src = fetchFromGitHub {
+    owner = "jtdx-project";
+    repo = "jtdx";
+    rev = "159";
+    sha256 = "sha256-5KlFBlzG3hKFFGO37c+VN+FvZKSnTQXvSorB+Grns8w=";
+  };
+
+  nativeBuildInputs = [
+    asciidoc asciidoctor autoconf automake cmake docbook_xsl gfortran libtool
+    qttools texinfo wrapQtAppsHook libsForQt5.qtwebsockets
+  ];
+  buildInputs = [ fftw fftwFloat libusb1 qtbase qtmultimedia qtserialport boost jtdxhamlib ];
+
+  meta = with lib; {
+    description = "JTDX is a fork of WSJT-X, an amateur radio communication program using very weak signals";
+    longDescription = ''
+      JTDX means "JT modes for DXing", it is being developed with main focus on
+      the sensitivity and decoding efficiency, both, in overcrowded and half
+      empty HF band conditions.
+
+      It is open source software distributed under the GPL v3 license, and is
+      based on the WSJT-X r6462 source code.
+
+      Optimal candidate selection logic, four/five pass decoding and decoders
+      based on the matched filters making JTDX performance quite different from
+      WSJT-X software for operation on the HF bands.
+
+      Almost all work goes around JT65 mode, decoding efficieny of JT9 mode is
+      the same as in WSJT-X and might be addressed in the future JTDX versions.
+    '';
+    homepage = "https://sourceforge.net/projects/jtdx/files/";
+    license = with licenses; [ gpl3Plus ];
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ CesarGallego nilp0inter ];
+  };
+}
diff --git a/pkgs/development/libraries/jtdxhamlib/default.nix b/pkgs/development/libraries/jtdxhamlib/default.nix
new file mode 100644
index 000000000000..fb3e79af7ca3
--- /dev/null
+++ b/pkgs/development/libraries/jtdxhamlib/default.nix
@@ -0,0 +1,81 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, perl
+, swig
+, gd
+, ncurses
+, python3
+, libxml2
+, tcl
+, libusb-compat-0_1
+, pkg-config
+, autoconf
+, automake
+, boost
+, libtool
+, perlPackages
+, pythonBindings ? true
+, tclBindings ? true
+, perlBindings ? true
+}:
+
+stdenv.mkDerivation rec {
+  pname = "jtdxhamlib";
+  version = "159";
+
+  src = fetchFromGitHub {
+    owner = "jtdx-project";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-20nrI+XICdYGgsydFP7DM/zMMcOMBCHz8JZUM10IOmc=";
+  };
+
+  nativeBuildInputs = [
+    swig
+    pkg-config
+    libtool
+    autoconf
+    automake
+  ];
+
+  buildInputs = [
+    gd
+    libxml2
+    libusb-compat-0_1
+    boost
+  ] ++ lib.optionals pythonBindings [ python3 ncurses ]
+    ++ lib.optionals tclBindings [ tcl ]
+    ++ lib.optionals perlBindings [ perl perlPackages.ExtUtilsMakeMaker ];
+
+  preConfigure = ''
+    ./bootstrap
+  '';
+
+  configureFlags = lib.optionals perlBindings [ "--with-perl-binding" ]
+    ++ lib.optionals tclBindings [ "--with-tcl-binding" "--with-tcl=${tcl}/lib/" ]
+    ++ lib.optionals pythonBindings [ "--with-python-binding" ]
+    ++ [ "--disable-winradio" "--without-cxx-binding" ];
+
+  installPhase = ''
+    make install-strip
+  '';
+
+  meta = with lib; {
+    description = "Ham radio control library modified for JTDX";
+    longDescription = ''
+    This is a fork of Hamlib modified for JTDX.
+
+    Hamlib provides a standardized programming interface that applications
+    can use to send the appropriate commands to a radio.
+
+    Also included in the package is a simple radio control program 'rigctl',
+    which lets one control a radio transceiver or receiver, either from
+    command line interface or in a text-oriented interactive interface.
+    '';
+    license = with licenses; [ gpl2Plus lgpl2Plus ];
+    homepage = "https://github.com/jtdx-project/jtdxhamlib";
+    maintainers = with maintainers; [ CesarGallego nilp0inter ];
+    platforms = with platforms; unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d7e51dae0ca1..495db8953808 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18520,6 +18520,8 @@ with pkgs;
   hamlib_3 = callPackage ../development/libraries/hamlib { };
   hamlib_4 = callPackage ../development/libraries/hamlib/4.nix { };
 
+  jtdxhamlib = callPackage ../development/libraries/jtdxhamlib { };
+
   heimdal = callPackage ../development/libraries/kerberos/heimdal.nix {
     inherit (darwin.apple_sdk.frameworks) CoreFoundation Security SystemConfiguration;
     autoreconfHook = buildPackages.autoreconfHook269;
@@ -31721,6 +31723,8 @@ with pkgs;
 
   wsjtx = qt5.callPackage ../applications/radio/wsjtx { };
 
+  jtdx = qt5.callPackage ../applications/radio/jtdx { };
+
   wxhexeditor = callPackage ../applications/editors/wxhexeditor {
     wxGTK = wxGTK31;
   };
