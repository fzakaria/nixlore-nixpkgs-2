From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freetype: init demos output
Date: Sun, 04 Oct 2020 21:18:02 +0000
Message-ID: <99594.patch.45394250c776@nixpkgs.nixlore.dev>
In-Reply-To: <99594@nixpkgs.nixlore.dev>
References: <99594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99594/commits/45394250c776228934f3754631e53c59dd0a1edb
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/freetype/default.nix            | 52 +++++++++++--
 .../libraries/freetype/fix-find-libX11.patch  | 73 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 3 files changed, 118 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/development/libraries/freetype/fix-find-libX11.patch

diff --git a/pkgs/development/libraries/freetype/default.nix b/pkgs/development/libraries/freetype/default.nix
index 24757af09e3d..ab40a9fb5e74 100644
--- a/pkgs/development/libraries/freetype/default.nix
+++ b/pkgs/development/libraries/freetype/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchurl
 , buildPackages
 , pkgconfig, which, makeWrapper
-, zlib, bzip2, libpng, gnumake, glib
+, zlib, bzip2, libpng, gnumake, glib, libtool, xorg
 
 , # FreeType supports LCD filtering (colloquially referred to as sub-pixel rendering).
   # LCD filtering is also known as ClearType and covered by several Microsoft patents.
@@ -31,15 +31,30 @@ in stdenv.mkDerivation rec {
     maintainers = with maintainers; [ ttuegel ];
   };
 
-  src = fetchurl {
-    url = "mirror://savannah/${pname}/${pname}-${version}.tar.xz";
-    sha256 = "12rd181yzz6952cyjqaa4253f5szam93cmhw18p33rnj4l8dchqm";
-  };
+  srcs = [
+    (fetchurl {
+      url = "mirror://savannah/${pname}/${pname}-${version}.tar.xz";
+      sha256 = "12rd181yzz6952cyjqaa4253f5szam93cmhw18p33rnj4l8dchqm";
+    })
+
+    (fetchurl {
+      url = "mirror://savannah/freetype/ft2demos-${version}.tar.xz";
+      sha256 = "1akd5n47qfn4ldap1nvkbdj3s5pfcmbifjc5d1cqdm2kpb8nbkix";
+    })
+  ];
+
+  sourceRoot = "freetype2";
+
+  dontMakeSourcesWritable = true;
+
+  postUnpack = ''
+    mv freetype-${version} freetype2
+  '';
 
-  propagatedBuildInputs = [ zlib bzip2 libpng ]; # needed when linking against freetype
+  propagatedBuildInputs = [ zlib bzip2 libpng xorg.libX11 ]; # needed when linking against freetype
 
   # dependence on harfbuzz is looser than the reverse dependence
-  nativeBuildInputs = [ pkgconfig which makeWrapper ]
+  nativeBuildInputs = [ pkgconfig which makeWrapper libtool ]
     # FreeType requires GNU Make, which is not part of stdenv on FreeBSD.
     ++ optional (!stdenv.isLinux) gnumake;
 
@@ -48,7 +63,7 @@ in stdenv.mkDerivation rec {
     ] ++
     optional useEncumberedCode ./enable-subpixel-rendering.patch;
 
-  outputs = [ "out" "dev" ];
+  outputs = [ "out" "dev" "demos" ];
 
   configureFlags = [ "--bindir=$(dev)/bin" "--enable-freetype-config" ];
 
@@ -62,12 +77,33 @@ in stdenv.mkDerivation rec {
 
   doCheck = true;
 
+  postPatch = ''
+    pushd ../ft2demos-${version}
+    echo "Applying demos patches"
+    cat ${./fix-find-libX11.patch} | patch -p1
+    popd
+  '';
+
+  postBuild = ''
+    pushd ../ft2demos-${version}
+    unset preBuild postBuild
+    echo "Building demos"
+    buildPhase
+    popd
+  '';
+
   postInstall = glib.flattenInclude + ''
     substituteInPlace $dev/bin/freetype-config \
       --replace ${buildPackages.pkgconfig} ${pkgconfig}
 
     wrapProgram "$dev/bin/freetype-config" \
       --set PKG_CONFIG_PATH "$PKG_CONFIG_PATH:$dev/lib/pkgconfig"
+
+    mkdir -p $demos/bin
+
+    for program in ../ft2demos-${version}/bin/{f,t}t*; do
+      libtool --mode=install install "$program" $demos/bin
+    done
   '';
 
 }
diff --git a/pkgs/development/libraries/freetype/fix-find-libX11.patch b/pkgs/development/libraries/freetype/fix-find-libX11.patch
new file mode 100644
index 000000000000..001850afce87
--- /dev/null
+++ b/pkgs/development/libraries/freetype/fix-find-libX11.patch
@@ -0,0 +1,73 @@
+diff --git a/graph/x11/rules.mk b/graph/x11/rules.mk
+index 9aa219a..319d9e7 100644
+--- a/graph/x11/rules.mk
++++ b/graph/x11/rules.mk
+@@ -48,30 +48,8 @@
+ #
+ FT_PATH := $(subst ;, ,$(subst :, ,$(subst $(SEP),/,$(PATH))))
+ 
+-ifndef X11_PATH
+-  ifneq ($(findstring X11/bin,$(FT_PATH)),)
+-    xversion := X11
+-  else
+-    ifneq ($(findstring X11R6/bin,$(FT_PATH)),)
+-      xversion := X11R6
+-    else
+-      ifneq ($(findstring X11R5/bin,$(FT_PATH)),)
+-        xversion := X11R5
+-      endif
+-    endif
+-  endif
+-
+-  ifdef xversion
+-    X11_PATH := $(filter %$(xversion)/bin,$(FT_PATH))
+-    X11_PATH := $(X11_PATH:%/bin=%)
+-  else
+-    X11_DIRS := /usr /usr/X11R6 /usr/local/X11R6
+-    X11_XLIB := include/X11/Xlib.h
+-    X11_PATH := $(foreach dir,$(X11_DIRS),$(wildcard $(dir)/$(X11_XLIB)))
+-    X11_PATH := $(X11_PATH:%/$(X11_XLIB)=%)
+-  endif
+-endif
+-
++X11_INCLUDE := $(shell pkg-config --cflags x11)
++GRAPH_LINK  += $(shell pkg-config --libs x11)
+ 
+ ##########################################################################
+ #
+@@ -80,19 +58,7 @@ endif
+ # gcc on the latter platform, which is why it is safe to use the flags
+ # `-L' and `-l' in GRAPH_LINK.
+ #
+-ifneq ($(X11_PATH),)
+-
+-  X11_INCLUDE := $(subst /,$(COMPILER_SEP),$(X11_PATH:%=%/include))
+-  X11_LIB     := $(subst /,$(COMPILER_SEP),$(X11_PATH:%=%/lib64) \
+-                                           $(X11_PATH:%=%/lib))
+-
+-  # The GRAPH_LINK variable is expanded each time an executable is linked
+-  # against the graphics library.
+-  #
+-  ifeq ($(PLATFORM),unix)
+-    GRAPH_LINK += $(X11_LIB:%=-R%)
+-  endif
+-  GRAPH_LINK += $(X11_LIB:%=-L%) -lX11
++ifneq ($(X11_INCLUDE),)
+ 
+   # Solaris needs a -lsocket in GRAPH_LINK.
+   #
+@@ -117,12 +83,12 @@ ifneq ($(X11_PATH),)
+ 	  $(LIBTOOL) --mode=compile $(CC) -static $(CFLAGS) \
+                      $(GRAPH_INCLUDES:%=$I%) \
+                      $I$(subst /,$(COMPILER_SEP),$(GR_X11)) \
+-                     $(X11_INCLUDE:%=$I%) \
++                     $(X11_INCLUDE) \
+                      $T$(subst /,$(COMPILER_SEP),$@ $<)
+   else
+ 	  $(CC) $(CFLAGS) $(GRAPH_INCLUDES:%=$I%) \
+                 $I$(subst /,$(COMPILER_SEP),$(GR_X11)) \
+-                $(X11_INCLUDE:%=$I%) \
++                $(X11_INCLUDE) \
+                 $T$(subst /,$(COMPILER_SEP),$@ $<)
+   endif
+ endif
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2b4682f5c555..fb5c490ba2bc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12453,6 +12453,7 @@ in
   };
 
   freetype = callPackage ../development/libraries/freetype { };
+  freetype-demos = pkgs.freetype.demos;
 
   frei0r = callPackage ../development/libraries/frei0r { };
 
