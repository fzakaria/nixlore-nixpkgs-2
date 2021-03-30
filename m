From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] LLVM: Move aliases to aliases.nix and switch to llvmPackages_latest
Date: Tue, 30 Mar 2021 14:51:42 +0000
Message-ID: <118076.patch.9fde6a02a932@nixpkgs.nixlore.dev>
In-Reply-To: <118076@nixpkgs.nixlore.dev>
References: <118076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118076/commits/9fde6a02a9323f5ced6b553d543871c0d5197818
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/discord/base.nix       |  4 +--
 .../remote/citrix-workspace/generic.nix       |  6 ++--
 pkgs/top-level/aliases.nix                    |  6 ++++
 pkgs/top-level/all-packages.nix               | 30 ++++++++++++-------
 pkgs/top-level/darwin-packages.nix            |  1 +
 pkgs/top-level/ocaml-packages.nix             |  4 ++-
 pkgs/top-level/python-packages.nix            | 21 +++++++++----
 7 files changed, 51 insertions(+), 21 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/base.nix b/pkgs/applications/networking/instant-messengers/discord/base.nix
index e4c588e6c18e..009c1ae47445 100644
--- a/pkgs/applications/networking/instant-messengers/discord/base.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/base.nix
@@ -1,7 +1,7 @@
 { pname, version, src, binaryName, desktopName
 , autoPatchelfHook, fetchurl, makeDesktopItem, lib, stdenv, wrapGAppsHook
 , alsaLib, at-spi2-atk, at-spi2-core, atk, cairo, cups, dbus, expat, fontconfig
-, freetype, gdk-pixbuf, glib, gtk3, libcxx, libdrm, libnotify, libpulseaudio, libuuid
+, freetype, gdk-pixbuf, glib, gtk3, llvmPackages, libdrm, libnotify, libpulseaudio, libuuid
 , libX11, libXScrnSaver, libXcomposite, libXcursor, libXdamage, libXext
 , libXfixes, libXi, libXrandr, libXrender, libXtst, libxcb
 , mesa, nspr, nss, pango, systemd, libappindicator-gtk3, libdbusmenu
@@ -30,7 +30,7 @@ in stdenv.mkDerivation rec {
   dontWrapGApps = true;
 
   libPath = lib.makeLibraryPath [
-    libcxx systemd libpulseaudio
+    llvmPackages.libcxx systemd libpulseaudio
     stdenv.cc.cc alsaLib atk at-spi2-atk at-spi2-core cairo cups dbus expat fontconfig freetype
     gdk-pixbuf glib gtk3 libnotify libX11 libXcomposite libuuid
     libXcursor libXdamage libXext libXfixes libXi libXrandr libXrender
diff --git a/pkgs/applications/networking/remote/citrix-workspace/generic.nix b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
index 35faeb20b751..c467c101eb72 100644
--- a/pkgs/applications/networking/remote/citrix-workspace/generic.nix
+++ b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
@@ -2,7 +2,7 @@
 , file, atk, alsaLib, cairo, fontconfig, gdk-pixbuf, glib, gnome3, gtk2-x11, gtk3
 , heimdal, krb5, libsoup, libvorbis, speex, openssl, zlib, xorg, pango, gtk2
 , gnome2, nss, nspr, gtk_engines, freetype, dconf, libpng12, libxml2
-, libjpeg, libredirect, tzdata, cacert, systemd, libcxxabi, libcxx, e2fsprogs, symlinkJoin
+, libjpeg, libredirect, tzdata, cacert, systemd, llvmPackages, e2fsprogs, symlinkJoin
 , libpulseaudio, pcsclite
 
 , homepage, version, prefix, hash
@@ -77,8 +77,8 @@ stdenv.mkDerivation rec {
     gtk_engines
     heimdal
     krb5
-    libcxx
-    libcxxabi
+    llvmPackages.libcxx
+    llvmPackages.libcxxabi
     libjpeg
     libpng12
     libsoup
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 040914662996..3731a956b04b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -988,5 +988,11 @@ mapAliases ({
   inherit (libsForQt5)
     sddm
   ;
+  inherit (llvmPackages_latest)
+    lld
+    lldb
+    libcxx
+    libcxxabi
+  ;
 
 })
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e0f37eda9df3..d245d38ce8c0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1362,7 +1362,9 @@ in
 
   gitless = callPackage ../applications/version-management/gitless { python = python3; };
 
-  gitter = callPackage  ../applications/networking/instant-messengers/gitter { };
+  gitter = callPackage  ../applications/networking/instant-messengers/gitter {
+    inherit (pkgs.llvmPackages) libcxx;
+  };
 
   gjs = callPackage ../development/libraries/gjs { };
 
@@ -2536,7 +2538,9 @@ in
 
   grim = callPackage ../tools/graphics/grim { };
 
-  gringo = callPackage ../tools/misc/gringo { };
+  gringo = callPackage ../tools/misc/gringo {
+    inherit (pkgs.llvmPackages) libcxx;
+  };
 
   grobi = callPackage ../tools/X11/grobi { };
 
@@ -9260,7 +9264,9 @@ in
 
   uptimed = callPackage ../tools/system/uptimed { };
 
-  upwork = callPackage ../applications/misc/upwork { };
+  upwork = callPackage ../applications/misc/upwork {
+    inherit (llvmPackages) libcxx;
+  };
 
   urjtag = callPackage ../tools/misc/urjtag { };
 
@@ -9887,10 +9893,11 @@ in
 
   chez-matchable = callPackage ../development/chez-modules/chez-matchable { };
 
+  # TODO: Move to pkgs/top-level/aliases.nix and switch to llvmPackages_latest:
   clang = llvmPackages.clang;
   clang-manpages = llvmPackages.clang-manpages;
 
-  clang-sierraHack = clang.override {
+  clang-sierraHack = llvmPackages.clang.override {
     name = "clang-wrapper-with-reexport-hack";
     bintools = darwin.binutils.override {
       useMacosReexportHack = true;
@@ -10767,7 +10774,6 @@ in
       Cocoa AudioToolbox OpenGL Foundation ForceFeedback;
   };
 
-  lld = llvmPackages.lld;
   lld_5 = llvmPackages_5.lld;
   lld_6 = llvmPackages_6.lld;
   lld_7 = llvmPackages_7.lld;
@@ -10776,7 +10782,6 @@ in
   lld_10 = llvmPackages_10.lld;
   lld_11 = llvmPackages_11.lld;
 
-  lldb = llvmPackages_latest.lldb;
   lldb_5 = llvmPackages_5.lldb;
   lldb_6 = llvmPackages_6.lldb;
   lldb_7 = llvmPackages_7.lldb;
@@ -10785,6 +10790,7 @@ in
   lldb_10 = llvmPackages_10.lldb;
   lldb_11 = llvmPackages_11.lldb;
 
+  # TODO: Move to pkgs/top-level/aliases.nix and switch to llvmPackages_latest:
   llvm = llvmPackages.llvm;
   llvm-manpages = llvmPackages.llvm-manpages;
 
@@ -11815,7 +11821,9 @@ in
   dust = callPackage ../development/interpreters/pixie/dust.nix { };
 
   buildRubyGem = callPackage ../development/ruby-modules/gem { };
-  defaultGemConfig = callPackage ../development/ruby-modules/gem-config { };
+  defaultGemConfig = callPackage ../development/ruby-modules/gem-config {
+    inherit (llvmPackages) libcxx;
+  };
   bundix = callPackage ../development/ruby-modules/bundix { };
   bundler = callPackage ../development/ruby-modules/bundler { };
   bundlerEnv = callPackage ../development/ruby-modules/bundler-env { };
@@ -12124,6 +12132,7 @@ in
     runJdk = jdk11_headless;
     stdenv = if stdenv.cc.isClang then llvmPackages.stdenv else stdenv;
     bazel_self = bazel_3;
+    inherit (llvmPackages) libcxx;
   };
 
   bazel_4 = callPackage ../development/tools/build-managers/bazel/bazel_4 {
@@ -12134,6 +12143,7 @@ in
     runJdk = jdk11_headless;
     stdenv = if stdenv.cc.isClang then llvmPackages.stdenv else stdenv;
     bazel_self = bazel_4;
+    inherit (llvmPackages) libcxx;
   };
 
   bazel-buildtools = callPackage ../development/tools/build-managers/bazel/buildtools { };
@@ -12393,9 +12403,6 @@ in
     inherit (llvmPackages_11) llvm clang-unwrapped;
   };
 
-  libcxx = llvmPackages.libcxx;
-  libcxxabi = llvmPackages.libcxxabi;
-
   librarian-puppet-go = callPackage ../development/tools/librarian-puppet-go { };
 
   libgcc = callPackage ../development/libraries/gcc/libgcc {
@@ -16776,6 +16783,8 @@ in
 
     inherit (pkgs.darwin) libobjc;
     inherit (pkgs.darwin.apple_sdk.frameworks) ApplicationServices OpenGL Cocoa AGL;
+
+    inherit (pkgs.llvmPackages) libcxx;
   };
 
   qmake48Hook = makeSetupHook
@@ -17999,6 +18008,7 @@ in
     inherit (darwin.apple_sdk.frameworks) Cocoa Foundation;
     inherit (darwin) libobjc;
     jdk = jdk8; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
+    inherit (llvmPackages) libcxx;
   };
 
   rWrapper = callPackage ../development/r-modules/wrapper.nix {
diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
index 3ece95c58451..68b01c7c46df 100644
--- a/pkgs/top-level/darwin-packages.nix
+++ b/pkgs/top-level/darwin-packages.nix
@@ -51,6 +51,7 @@ in
 
   maloader = callPackage ../os-specific/darwin/maloader {
     inherit (darwin) opencflite;
+    inherit (pkgs.llvmPackages) libcxx;
   };
 
   insert_dylib = callPackage ../os-specific/darwin/insert_dylib { };
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 61728d14095e..0162892ec485 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -309,7 +309,9 @@ let
 
     easy-format = callPackage ../development/ocaml-modules/easy-format { };
 
-    eigen = callPackage ../development/ocaml-modules/eigen { };
+    eigen = callPackage ../development/ocaml-modules/eigen {
+      inherit (pkgs.llvmPackages) libcxx;
+    };
 
     either = callPackage ../development/ocaml-modules/either { };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5e925957e572..e5bdbddd7a44 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1708,7 +1708,9 @@ in {
 
   datashape = callPackage ../development/python-modules/datashape { };
 
-  datatable = callPackage ../development/python-modules/datatable { };
+  datatable = callPackage ../development/python-modules/datatable {
+    inherit (pkgs.llvmPackages) libcxx;
+  };
 
   dateparser = if isPy27 then
     callPackage ../development/python-modules/dateparser/0.x.nix { }
@@ -3681,7 +3683,9 @@ in {
   kivy-garden = callPackage ../development/python-modules/kivy-garden { };
 
   kiwisolver = if isPy3k then
-    callPackage ../development/python-modules/kiwisolver { }
+    callPackage ../development/python-modules/kiwisolver {
+      inherit (llvmPackages) libcxx;
+    }
   else
     callPackage ../development/python-modules/kiwisolver/1_1.nix { };
 
@@ -4700,7 +4704,9 @@ in {
 
   num2words = callPackage ../development/python-modules/num2words { };
 
-  numba = callPackage ../development/python-modules/numba { };
+  numba = callPackage ../development/python-modules/numba {
+    inherit (pkgs.llvmPackages) libcxx;
+  };
 
   numcodecs = callPackage ../development/python-modules/numcodecs { };
 
@@ -4886,7 +4892,9 @@ in {
   pamqp = callPackage ../development/python-modules/pamqp { };
 
   pandas = if isPy3k then
-    callPackage ../development/python-modules/pandas { }
+    callPackage ../development/python-modules/pandas {
+      inherit (pkgs.llvmPackages) libcxx;
+    }
   else
     callPackage ../development/python-modules/pandas/2.nix { };
 
@@ -5356,6 +5364,7 @@ in {
     # If a protobuf upgrade causes many Python packages to fail, please pin it here to the previous version.
     doCheck = !isPy3k;
     inherit (pkgs) protobuf;
+    inherit (pkgs.llvmPackages) libcxx;
   };
 
   protobuf3-to-dict = callPackage ../development/python-modules/protobuf3-to-dict { };
@@ -5434,7 +5443,9 @@ in {
 
   py3buddy = toPythonModule (callPackage ../development/python-modules/py3buddy { });
 
-  py3exiv2 = callPackage ../development/python-modules/py3exiv2 { };
+  py3exiv2 = callPackage ../development/python-modules/py3exiv2 {
+    inherit (pkgs.llvmPackages) libcxx;
+  };
 
   py3status = callPackage ../development/python-modules/py3status { };
 
