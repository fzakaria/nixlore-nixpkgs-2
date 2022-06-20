From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/41] koreader: build from source
Date: Mon, 20 Jun 2022 12:25:33 +0000
Message-ID: <178320.patch.1369e739234f@nixpkgs.nixlore.dev>
In-Reply-To: <178320@nixpkgs.nixlore.dev>
References: <178320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178320/commits/1369e739234f12ed1253f6c203139353300376d6
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/koreader/default.nix   | 221 ++++++++++++------
 pkgs/applications/misc/koreader/fonts.nix     |  49 ++++
 .../patches/do-not-override-lua-paths.patch   |  39 ++++
 .../dont-obliterate-uncommitted-stuff.patch   |  13 ++
 .../koreader/patches/omit-lua-spore.patch     |  25 ++
 pkgs/applications/misc/koreader/vendored.nix  | 221 ++++++++++++++++++
 6 files changed, 497 insertions(+), 71 deletions(-)
 create mode 100644 pkgs/applications/misc/koreader/fonts.nix
 create mode 100644 pkgs/applications/misc/koreader/patches/do-not-override-lua-paths.patch
 create mode 100644 pkgs/applications/misc/koreader/patches/dont-obliterate-uncommitted-stuff.patch
 create mode 100644 pkgs/applications/misc/koreader/patches/omit-lua-spore.patch
 create mode 100644 pkgs/applications/misc/koreader/vendored.nix

diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
index 8706f4c719ba..b28c251f77dd 100644
--- a/pkgs/applications/misc/koreader/default.nix
+++ b/pkgs/applications/misc/koreader/default.nix
@@ -1,98 +1,177 @@
-{ lib, stdenv
+{ lib
+, stdenv
 , fetchurl
-, makeWrapper
-, dpkg
+, fetchgit
+, fetchFromGitHub
+, git
+, pkgconfig
+, cmake
+, coreutils
+, autoconf
+, automake
+, libtool
+, luajit
+, luarocks
+, luaPackages
+, perl
+, which
+, python27
 , glib
 , gnutar
 , gtk3-x11
-, luajit
 , sdcv
 , SDL2
-, noto-fonts
-, nerdfonts }:
+, nerdfonts
+}:
 let
-  font-droid = nerdfonts.override { fonts = [ "DroidSansMono" ]; };
-  noto-rev = "a19de47f845dbd4c61b884c7ff90ce993555d05d";
-  files =
-   [{name = "NotoSans-Regular.ttf"; path="NotoSans"; hash = "sha256-PIOX7JZQ0O+FvQf8IJnakfqWTrsp2+OaOLlGF373nZs=";}
-   {name = "NotoSans-Bold.ttf"; path="NotoSans"; hash = "sha256-Dz9gi6+NiEgPOZdHhxs3QUTq+eb4iA0ssZz8o6wlZpc=";}
-   {name = "NotoSans-Italic.ttf"; path="NotoSans"; hash = "sha256-e9NTALuKb2qi9DFKAgLH/iy51QeKkDM5uLg0CnjzwxI=";}
-   {name = "NotoSans-BoldItalic.ttf"; path="NotoSans"; hash = "sha256-65qbrVz3qIzDBlc7qeIjm5VEPihcyE9fAsOISMGwb5E=";}
-   {name = "NotoSerif-Regular.ttf"; path="NotoSerif"; hash = "sha256-yPZpzrLJxgzPVRmLMF4IqZf/ynmjjMfutVHmQ8vmZQU=";}
-   {name = "NotoSerif-Bold.ttf"; path="NotoSerif"; hash = "sha256-OyCGqGm83tKutEFvwoHO7J1s48BnVs2hn492NjYgTn0=";}
-   {name = "NotoSerif-Italic.ttf"; path="NotoSerif"; hash = "sha256-Dqgda1T8iqXf8P1uvnz6Qx6ebPdHqNSqM1gfoKrM/+o=";}
-   {name = "NotoSerif-BoldItalic.ttf"; path="NotoSerif"; hash = "sha256-T7hzcUW0pQPVSK9LUXr9/FMuRKlqwVN4JX6CV0EzTuw=";}
-   {name = "NotoSansArabicUI-Regular.ttf"; path="NotoSansArabicUI"; hash = "sha256-bD2IHntzr/sjDSDne0SgvSp1yl7IdaT6AJea2lyYk1I=";}
-   {name = "NotoSansArabicUI-Bold.ttf"; path="NotoSansArabicUI"; hash = "sha256-hNQH1vKll+8brsc5j/mPmHaYpm5dc00srqo9UJ6ECf0=";}
-   {name = "NotoSansDevanagariUI-Regular.ttf"; path="NotoSansDevanagariUI"; hash = "sha256-fC6cKx7J0qpMFTOyRn/EFIRmZnQ1msJGK8bOsYXY6QA=";}
-   {name = "NotoSansBengaliUI-Regular.ttf"; path="NotoSansBengaliUI"; hash = "sha256-+v5m3SVUYqKXiK6bdW28AZ/7TUPHT+PWCc4csUMmH0w=";}
-   ];
-  getFont = {name, path, hash}: fetchurl {
-    url =  "https://github.com/googlefonts/noto-fonts/raw/${noto-rev}/hinted/ttf/${path}/${name}";
-    sha256 = hash;
-    passthru = {inherit name; };
-  };
-  noto-fonts-cjk = fetchurl {
-    url =
-      let
-        version = "165c01b46ea533872e002e0785ff17e44f6d97d8";
-      in
-      "https://github.com/googlefonts/noto-cjk/raw/${version}/Sans/OTF/SimplifiedChinese/NotoSansCJKsc-Regular.otf";
-    sha256 = "sha256-LHYlT2/Def3fzgp+hPtThbsTXT45kpT27rZoDQNlt0s=";
-    passthru = {name = "NotoSansCJKsc-Regular.otf"; };
-  };
-  noto-fonts = map getFont files ++ [noto-fonts-cjk];
-in stdenv.mkDerivation rec {
+
+  # maybe this should go in lib/attrs.nix?
+  mapAttrsToConcatStringSep = sep: func: val:
+    lib.concatStringsSep sep (lib.mapAttrsToList func val);
+
+  # read the vendored.nix file and add additional attrs which can be
+  # computed from those which are hand-maintained (see vendored.nix)
+  vendored = lib.mapAttrs (name: attrs:
+    with attrs;
+    let
+      isGit = attrs?tag || attrs?rev;
+      dest = if isGit
+             then "base/thirdparty/${name}/build/git_checkout/${name}"
+             else "base/thirdparty/${name}/build/downloads/${filename}";
+      fetched =
+        if isGit
+        then fetchgit {
+          inherit (attrs) url hash;
+          leaveDotGit = true;
+          rev = attrs.tag or attrs.rev;
+        }
+        else fetchurl {
+          inherit (attrs) url hash;
+        };
+    in attrs // { inherit isGit dest fetched; })
+    (import ./vendored.nix);
+
+  fonts = import ./fonts.nix { inherit lib fetchurl nerdfonts; };
+
   pname = "koreader";
   version = "2022.05.1";
 
-  src = fetchurl {
-    url =
-      "https://github.com/koreader/koreader/releases/download/v${version}/koreader-${version}-amd64.deb";
-    sha256 = "sha256-Uz8fzF/SdKNRywoIb8B/iHRuXDwRyw7wH7bL9vRzPfY=";
+in stdenv.mkDerivation {
+  inherit pname version;
+
+  src = fetchFromGitHub {
+    owner = "koreader";
+    repo = "koreader";
+    rev = "v${version}";
+    hash = "sha256-ndVbuL2kspyv5FSBwdAEJEKR9xBh/VbTuC6tHOQqXc0=";
+    fetchSubmodules = true;
   };
 
-  sourceRoot = ".";
-  nativeBuildInputs = [ makeWrapper dpkg ];
+  postUnpack =
+    # fetch the vendored deps and put them where koreader expects them to be
+    mapAttrsToConcatStringSep "\n"
+      (name: attrs: with attrs; ''
+        mkdir -p $(dirname $sourceRoot/${dest})
+        ln -s ${fetched} $sourceRoot/${dest}
+        chmod -R u+w $sourceRoot/${dest}
+        '')
+      vendored;
+
+  prePatch = ''
+    substituteInPlace \
+      base/thirdparty/openssl/build/git_checkout/openssl/config \
+      --replace /usr/bin/env ${coreutils}/bin/env
+
+    # when setting --libdir explicitly, newer libtools like nixpkgs'
+    # expect a trailing slash; otherwise you get "cannot install...to
+    # a directory not ending in"
+    substituteInPlace \
+      base/thirdparty/harfbuzz/CMakeLists.txt \
+      --replace BINARY_DIR}/lib BINARY_DIR}/lib/
+    '';
+
+  patches = [
+    # koreader's build scripts silently delete uncommitted changes
+    ./patches/dont-obliterate-uncommitted-stuff.patch
+
+    # koreader vendors lua, but does not vendor luarocks, so headaches
+    # arise if the non-vendored luarocks is not based on exactly the
+    # same version of lua as the one which is vendored.
+    ./patches/do-not-override-lua-paths.patch
+
+    # omit lua-Spore from the build.  this is obviously unacceptable
+    # for merging, but at the moment it can't find luajson, and I
+    # can't seem to get the build process to use the one from nixpkgs.
+    ./patches/omit-lua-spore.patch
+  ];
+
+  postPatch =
+    # Fetchgit does not fetch git tags when cloning a repo, since the
+    # set of tags delivered by 'git clone' is not covered by the
+    # commit hash and will change over time as upstream adds/removes
+    # tags.  However koreader expects to find the fetched tag in the
+    # local clone; if it doesn't, it will try to fetch from the
+    # origin.  So we recreate the tag.  Before doing so we add a
+    # commit for any uncommitted changes created in the prePatch and
+    # patch phases above.
+    #
+    # This cannot be done earlier than postPatch because the patching
+    # will change the tag's commit.
+    #
+    # Note that we cannot apply patches to any of the vendored
+    # dependencies which koreader references by commit-hash -- unless
+    # we patch the commit-hash in koreader's cmake files.  Only the
+    # tag-referenced dependencies are malleable.
+    mapAttrsToConcatStringSep "\n"
+      (name: attrs: lib.optionalString (attrs?tag) ''
+        git -C ${attrs.dest} config --local user.email "you@example.com"
+        git -C ${attrs.dest} config --local user.name  "Your Name"
+        git -C ${attrs.dest} add -A
+        git -C ${attrs.dest} commit -m postPatch || true
+        git -C ${attrs.dest} tag -f ${attrs.tag}
+        '')
+      vendored;
+
+  nativeBuildInputs = [
+    git
+    cmake
+    autoconf
+    automake
+    libtool
+    pkgconfig
+    which
+    perl
+    coreutils
+    luarocks
+    python27
+  ];
+
   buildInputs = [
     glib
+    luajit
     gnutar
     gtk3-x11
-    luajit
     sdcv
     SDL2
+    luaPackages.luajson
+  ];
+
+  dontUseCmakeConfigure = true;
+  dontUseCmakeBuildDir = true;
+
+  makeFlags = [
+    "PARALLEL_JOBS=$NIX_BUILD_CORES"
   ];
-  unpackCmd = "dpkg-deb -x ${src} .";
-
-  dontConfigure = true;
-  dontBuild = true;
-
-  installPhase = ''
-    mkdir -p $out
-    cp -R usr/* $out/
-    ln -sf ${luajit}/bin/luajit $out/lib/koreader/luajit
-    ln -sf ${sdcv}/bin/sdcv $out/lib/koreader/sdcv
-    ln -sf ${gnutar}/bin/tar $out/lib/koreader/tar
-    find $out -xtype l -delete
-    notoFonts=(${lib.concatStringsSep " " noto-fonts})
-    notoFontsTargets=(${lib.concatStringsSep " " (map (x: x.name) noto-fonts)})
-    for i in ''${!notoFonts[@]}; do
-      file=''${notoFonts[$i]}
-      target=''${notoFontsTargets[$i]}
-      cp "$file" "$out/lib/koreader/fonts/noto/$target"
-    done
-    ln -s "${font-droid}/share/fonts/opentype/NerdFonts/Droid Sans Mono Nerd Font Complete Mono.otf" $out/lib/koreader/fonts/droid/DroidSansMono.ttf
-    wrapProgram $out/bin/koreader --prefix LD_LIBRARY_PATH : ${
-      lib.makeLibraryPath [ gtk3-x11 SDL2 glib ]
-    }
-  '';
+
+  # koreader does not have a separate `make install` target
+  installPhase = fonts.installPhase;
 
   meta = with lib; {
     homepage = "https://github.com/koreader/koreader";
     description =
       "An ebook reader application supporting PDF, DjVu, EPUB, FB2 and many more formats, running on Cervantes, Kindle, Kobo, PocketBook and Android devices";
-    platforms = intersectLists platforms.x86_64 platforms.linux;
     license = licenses.agpl3Only;
-    maintainers = with maintainers; [ contrun neonfuz];
+    maintainers = with maintainers; [ contrun neonfuz amjoseph ];
+    sourceProvenance = [ ];
   };
 }
diff --git a/pkgs/applications/misc/koreader/fonts.nix b/pkgs/applications/misc/koreader/fonts.nix
new file mode 100644
index 000000000000..2d3e0164b8e5
--- /dev/null
+++ b/pkgs/applications/misc/koreader/fonts.nix
@@ -0,0 +1,49 @@
+{ lib
+, fetchurl
+, nerdfonts
+}:
+let
+  font-droid = nerdfonts.override { fonts = [ "DroidSansMono" ]; };
+  noto-rev = "a19de47f845dbd4c61b884c7ff90ce993555d05d";
+  files =
+    [{name = "NotoSans-Regular.ttf"; path="NotoSans"; hash = "sha256-PIOX7JZQ0O+FvQf8IJnakfqWTrsp2+OaOLlGF373nZs=";}
+     {name = "NotoSans-Bold.ttf"; path="NotoSans"; hash = "sha256-Dz9gi6+NiEgPOZdHhxs3QUTq+eb4iA0ssZz8o6wlZpc=";}
+     {name = "NotoSans-Italic.ttf"; path="NotoSans"; hash = "sha256-e9NTALuKb2qi9DFKAgLH/iy51QeKkDM5uLg0CnjzwxI=";}
+     {name = "NotoSans-BoldItalic.ttf"; path="NotoSans"; hash = "sha256-65qbrVz3qIzDBlc7qeIjm5VEPihcyE9fAsOISMGwb5E=";}
+     {name = "NotoSerif-Regular.ttf"; path="NotoSerif"; hash = "sha256-yPZpzrLJxgzPVRmLMF4IqZf/ynmjjMfutVHmQ8vmZQU=";}
+     {name = "NotoSerif-Bold.ttf"; path="NotoSerif"; hash = "sha256-OyCGqGm83tKutEFvwoHO7J1s48BnVs2hn492NjYgTn0=";}
+     {name = "NotoSerif-Italic.ttf"; path="NotoSerif"; hash = "sha256-Dqgda1T8iqXf8P1uvnz6Qx6ebPdHqNSqM1gfoKrM/+o=";}
+     {name = "NotoSerif-BoldItalic.ttf"; path="NotoSerif"; hash = "sha256-T7hzcUW0pQPVSK9LUXr9/FMuRKlqwVN4JX6CV0EzTuw=";}
+     {name = "NotoSansArabicUI-Regular.ttf"; path="NotoSansArabicUI"; hash = "sha256-bD2IHntzr/sjDSDne0SgvSp1yl7IdaT6AJea2lyYk1I=";}
+     {name = "NotoSansArabicUI-Bold.ttf"; path="NotoSansArabicUI"; hash = "sha256-hNQH1vKll+8brsc5j/mPmHaYpm5dc00srqo9UJ6ECf0=";}
+     {name = "NotoSansDevanagariUI-Regular.ttf"; path="NotoSansDevanagariUI"; hash = "sha256-fC6cKx7J0qpMFTOyRn/EFIRmZnQ1msJGK8bOsYXY6QA=";}
+     {name = "NotoSansBengaliUI-Regular.ttf"; path="NotoSansBengaliUI"; hash = "sha256-+v5m3SVUYqKXiK6bdW28AZ/7TUPHT+PWCc4csUMmH0w=";}
+    ];
+  getFont = {name, path, hash}: fetchurl {
+    url =  "https://github.com/googlefonts/noto-fonts/raw/${noto-rev}/hinted/ttf/${path}/${name}";
+    sha256 = hash;
+    passthru = {inherit name; };
+  };
+  noto-fonts-cjk = fetchurl {
+    url =
+      let
+        version = "165c01b46ea533872e002e0785ff17e44f6d97d8";
+      in
+        "https://github.com/googlefonts/noto-cjk/raw/${version}/Sans/OTF/SimplifiedChinese/NotoSansCJKsc-Regular.otf";
+    sha256 = "sha256-LHYlT2/Def3fzgp+hPtThbsTXT45kpT27rZoDQNlt0s=";
+    passthru = {name = "NotoSansCJKsc-Regular.otf"; };
+  };
+  noto-fonts = map getFont files ++ [noto-fonts-cjk];
+in
+{
+  installPhase = ''
+    notoFonts=(${lib.concatStringsSep " " noto-fonts})
+    notoFontsTargets=(${lib.concatStringsSep " " (map (x: x.name) noto-fonts)})
+    for i in ''${!notoFonts[@]}; do
+      file=''${notoFonts[$i]}
+      target=''${notoFontsTargets[$i]}
+      cp "$file" "$out/lib/koreader/fonts/noto/$target"
+    done
+    ln -s "${font-droid}/share/fonts/opentype/NerdFonts/Droid Sans Mono Nerd Font Complete Mono.otf" $out/lib/koreader/fonts/droid/DroidSansMono.ttf
+    '';
+}
diff --git a/pkgs/applications/misc/koreader/patches/do-not-override-lua-paths.patch b/pkgs/applications/misc/koreader/patches/do-not-override-lua-paths.patch
new file mode 100644
index 000000000000..13b78cfb8b65
--- /dev/null
+++ b/pkgs/applications/misc/koreader/patches/do-not-override-lua-paths.patch
@@ -0,0 +1,39 @@
+diff --git a/base/thirdparty/lua-Spore/CMakeLists.txt b/base/thirdparty/lua-Spore/CMakeLists.txt
+index 9094e372..3d78eedd 100644
+--- a/base/thirdparty/lua-Spore/CMakeLists.txt
++++ b/base/thirdparty/lua-Spore/CMakeLists.txt
+@@ -25,7 +25,7 @@ if(DEFINED LIBFLAG)
+     set(BUILD_CMD "${BUILD_CMD} LIBFLAG=\"${LIBFLAG}\"")
+ endif()
+ set(BUILD_CMD "${BUILD_CMD} CC=\"${CC}\" CFLAGS=\"${CFLAGS}\" LD=\"${LD}\"")
+-set(BUILD_CMD "${BUILD_CMD} LUA_INCDIR=\"${LUA_INCDIR}\" LUA_LIBDIR=\"${LUA_LIBDIR}\"")
++#set(BUILD_CMD "${BUILD_CMD} LUA_INCDIR=\"${LUA_INCDIR}\" LUA_LIBDIR=\"${LUA_LIBDIR}\"")
+ 
+ set(PATCH_CMD sh -c "mkdir -p doc && ${ISED} \"s| 'luasocket|--'luasocket|g\" ${LUA_SPORE_ROCKSPEC}")
+ 
+diff --git a/base/thirdparty/lua-htmlparser/CMakeLists.txt b/base/thirdparty/lua-htmlparser/CMakeLists.txt
+index 762cadf9..db44bb53 100644
+--- a/base/thirdparty/lua-htmlparser/CMakeLists.txt
++++ b/base/thirdparty/lua-htmlparser/CMakeLists.txt
+@@ -25,7 +25,7 @@ if(DEFINED LIBFLAG)
+     set(BUILD_CMD "${BUILD_CMD} LIBFLAG=\"${LIBFLAG}\"")
+ endif()
+ set(BUILD_CMD "${BUILD_CMD} CC=\"${CC}\" CFLAGS=\"${CFLAGS}\" LD=\"${LD}\"")
+-set(BUILD_CMD "${BUILD_CMD} LUA_INCDIR=\"${LUA_INCDIR}\" LUA_LIBDIR=\"${LUA_LIBDIR}\"")
++#set(BUILD_CMD "${BUILD_CMD} LUA_INCDIR=\"${LUA_INCDIR}\" LUA_LIBDIR=\"${LUA_LIBDIR}\"")
+ 
+ ko_write_gitclone_script(
+     GIT_CLONE_SCRIPT_FILENAME
+diff --git a/base/thirdparty/lua-rapidjson/CMakeLists.txt b/base/thirdparty/lua-rapidjson/CMakeLists.txt
+index 1ccbe754..afcd7043 100644
+--- a/base/thirdparty/lua-rapidjson/CMakeLists.txt
++++ b/base/thirdparty/lua-rapidjson/CMakeLists.txt
+@@ -29,7 +29,7 @@ endif()
+ set(BUILD_CMD sh -c "${LUAROCKS} make --tree=${OUTPUT_DIR}/rocks ${LUA_RAPIDJSON_ROCKSPEC}")
+ set(BUILD_CMD "${BUILD_CMD} CC=\"${CC}\" CXX=\"${CXX}\"")
+ set(BUILD_CMD "${BUILD_CMD} CFLAGS=\"${CFLAGS}\" CXXFLAGS=\"${CXXFLAGS}\" LDFLAGS=\"${LDFLAGS} ${LIBFLAG}\"")
+-set(BUILD_CMD "${BUILD_CMD} LUA_INCDIR=\"${LUA_INCDIR}\" LUA_LIBDIR=\"${LUA_LIBDIR}\"")
++#set(BUILD_CMD "${BUILD_CMD} LUA_INCDIR=\"${LUA_INCDIR}\" LUA_LIBDIR=\"${LUA_LIBDIR}\"")
+ if(DEFINED LUALIB)
+     set(BUILD_CMD "${BUILD_CMD} LUALIB=\"${LUALIB}\"")
+ endif()
diff --git a/pkgs/applications/misc/koreader/patches/dont-obliterate-uncommitted-stuff.patch b/pkgs/applications/misc/koreader/patches/dont-obliterate-uncommitted-stuff.patch
new file mode 100644
index 000000000000..2b9cc3f1c3bb
--- /dev/null
+++ b/pkgs/applications/misc/koreader/patches/dont-obliterate-uncommitted-stuff.patch
@@ -0,0 +1,13 @@
+diff --git a/Makefile.third b/Makefile.third
+index a5c0c541..e7a2e5f3 100644
+--- a/base/Makefile.third
++++ b/base/Makefile.third
+@@ -5,7 +5,7 @@
+ fetchthirdparty:
+ 	git submodule init
+ 	git submodule sync
+-	git submodule foreach --recursive git reset --hard
++	#git submodule foreach --recursive git reset --hard
+ 	git submodule update
+ 	@echo "cleaning up crengine checkout..."
+ 	@rm -rf thirdparty/kpvcrlib/crengine/thirdparty
diff --git a/pkgs/applications/misc/koreader/patches/omit-lua-spore.patch b/pkgs/applications/misc/koreader/patches/omit-lua-spore.patch
new file mode 100644
index 000000000000..ab36bf78c016
--- /dev/null
+++ b/pkgs/applications/misc/koreader/patches/omit-lua-spore.patch
@@ -0,0 +1,25 @@
+diff --git a/Makefile b/Makefile
+index f8d8cefb..1162bab4 100644
+--- a/base/Makefile
++++ b/base/Makefile
+@@ -24,7 +24,6 @@ all: $(OUTPUT_DIR)/libs $(if $(ANDROID),,$(LUAJIT)) \
+ 		$(TURBO_FFI_WRAP_LIB) \
+ 		$(LUA_HTMLPARSER_ROCK) \
+ 		$(LUA_RAPIDJSON_ROCK) \
+-		$(LUA_SPORE_ROCK) \
+ 		$(if $(ANDROID),$(LPEG_DYNLIB) $(LPEG_RE),) \
+ 		$(if $(WIN32),,$(ZMQ_LIB) $(CZMQ_LIB)) \
+ 		$(if $(WIN32),,$(OUTPUT_DIR)/sdcv) \
+diff --git a/Makefile.defs b/Makefile.defs
+index 26febdef..9f963acb 100644
+--- a/base/Makefile.defs
++++ b/base/Makefile.defs
+@@ -966,7 +966,7 @@ CMAKE_THIRDPARTY_LIBS := $(CMAKE_THIRDPARTY_LIBS),luajit,lpeg,turbo
+ CMAKE_THIRDPARTY_LIBS := $(CMAKE_THIRDPARTY_LIBS),zyre,czmq,filemq,libzmq
+ CMAKE_THIRDPARTY_LIBS := $(CMAKE_THIRDPARTY_LIBS),libk2pdfopt,tesseract,leptonica
+ CMAKE_THIRDPARTY_LIBS := $(CMAKE_THIRDPARTY_LIBS),lj-wpaclient
+-CMAKE_THIRDPARTY_LIBS := $(CMAKE_THIRDPARTY_LIBS),lua-htmlparser,lua-rapidjson,lua-Spore,luasec,luasocket,libffi,glib,lodepng,minizip
++CMAKE_THIRDPARTY_LIBS := $(CMAKE_THIRDPARTY_LIBS),lua-htmlparser,lua-rapidjson,luasec,luasocket,libffi,glib,lodepng,minizip
+ CMAKE_THIRDPARTY_LIBS := $(CMAKE_THIRDPARTY_LIBS),djvulibre,mupdf,freetype2,harfbuzz,giflib,libpng,zlib
+ CMAKE_THIRDPARTY_LIBS := $(CMAKE_THIRDPARTY_LIBS),tar,sdcv,libiconv,gettext,libjpeg-turbo,popen-noshell,sqlite
+ CMAKE_THIRDPARTY_LIBS := $(CMAKE_THIRDPARTY_LIBS),openssl,dropbear,openssh
diff --git a/pkgs/applications/misc/koreader/vendored.nix b/pkgs/applications/misc/koreader/vendored.nix
new file mode 100644
index 000000000000..a819528d67a6
--- /dev/null
+++ b/pkgs/applications/misc/koreader/vendored.nix
@@ -0,0 +1,221 @@
+# The contents of this file are updated manually, by hand, since the
+# upstream data are in "cmake syntax" which does not appear to have a
+# parser other than cmake itself.  That's the bad news.
+#
+# The good news is that koreader's custom fetch-git-repository scripts
+# will check to see if the prefetched copy is at the expected commit
+# or tag name.  If it is not, then koreader will attempt to do the
+# fetch over the network itself, which will fail in a sandboxed build.
+#
+# So: although the updating of this list is not automated, the check
+# (on version bumps) that it is up-to-date *is* automatic.
+{
+  # vendored tarball repos
+  zlib = {
+    url = "http://gentoo.osuosl.org/distfiles/zlib-1.2.11.tar.gz";
+    hash = "sha256-w+Xp/dUATctUL+2l7k8P8HRGKLr47S3V1m+MoRl8saE=";
+    filename = "zlib-1.2.11.tar.gz";
+  };
+  sqlite = {
+    url = "https://www.sqlite.org/2022/sqlite-autoconf-3380200.tar.gz";
+    hash = "sha256-55dKoUMLrWkKXp95pu5chJKtqCadxnWHWtD7dH18raQ=";
+    filename = "sqlite-autoconf-3380200.tar.gz";
+  };
+  dropbear = {
+    url = "http://deb.debian.org/debian/pool/main/d/dropbear/dropbear_2018.76.orig.tar.bz2";
+    hash = "sha256-8vuRZ+yoz5NFal/B1Pr3CZAqOrcN1E41LzrLw//a6mU=";
+    filename = "dropbear_2018.76.orig.tar.bz2";
+  };
+  gettext = {
+    url = "http://ftpmirror.gnu.org/gettext/gettext-0.21.tar.gz";
+    hash = "sha256-x30NoxAq7JwH9DZx5gYR6/+JqZbvFZSXzo5Z0HV4axI=";
+    filename = "gettext-0.21.tar.gz";
+  };
+
+  # vendored git repos
+  curl = {
+    url = "https://github.com/curl/curl.git";
+    tag = "curl-7_80_0";
+    hash = "sha256-JTgazRsPm4F8RIs38wPq/lC/xhkdzMFuYb65WE94u3Q=";
+  };
+  czmq = {
+    url = "https://github.com/zeromq/czmq.git";
+    rev = "2a0ddbc4b2dde623220d7f4980ddd60e910cfa78";
+    hash = "sha256-njdKRMc9a7gL1hwG6cs/bZqCqtc59NRAud4UKedRvRo=";
+  };
+  djvulibre = {
+    url = "https://gitlab.com/koreader/djvulibre.git";
+    tag = "release.3.5.28";
+    hash = "sha256-zN6YfF4yFS+HhJMgnDsz+KYlCUZVinq16TUwHT+TSeE=";
+  };
+  fbink = {
+    url = "https://github.com/NiLuJe/FBInk.git";
+    rev = "b7a81463502c8a445e85edd8e1903dca0ede7f5f";
+    hash = "sha256-nEDlmY8w/jgJvM+9uOYvbhbTlFKBQ7iWTSAA8U7nt2M=";
+  };
+  freetype2 = {
+    url = "https://gitlab.com/koreader/freetype2.git";
+    tag = "VER-2-11-1";
+    hash = "sha256-fmwVVMBJeuSJJHhNi3kA5F2Hn2GEdjIoA+ftv0k4ta0=";
+  };
+  fribidi = {
+    url = "https://github.com/fribidi/fribidi.git";
+    tag = "v1.0.11";
+    hash = "sha256-XxeKQxERM0cSmjTi0GkeouVumW8tvgEp3eS9YkcINus=";
+  };
+  giflib = {
+    url = "https://gitlab.com/koreader/giflib.git";
+    tag = "5.1.4";
+    hash = "sha256-gj6kzvhdReEkQ4sOQ/QCf+q/NX4Agyq3oRG3OEqU9Yg=";
+  };
+  glib = {
+    url = "https://github.com/GNOME/glib.git";
+    tag = "2.58.3";
+    hash = "sha256-hP7bk2YnWGIWaPRxpiNs3iPsapBejtodfDzjJe5Lu5M=";
+  };
+  harfbuzz = {
+    url = "https://github.com/harfbuzz/harfbuzz.git";
+    tag = "3.0.0";
+    hash = "sha256-vW9OSgjRc0pd0CVwab3+9fiCw/CXfqjaZ3//Sucxceo=";
+  };
+  kobo-usbms = {
+    url = "https://github.com/koreader/KoboUSBMS.git";
+    tag = "v1.3.1";
+    hash = "sha256-klwrjW6ESbgcytGEF3RwQJbJMXejCw6dtEWO39hm/uA=";
+  };
+  leptonica = {
+    url = "https://github.com/DanBloomberg/leptonica.git";
+    tag = "1.74.1";
+    hash = "sha256-ZOXQT5G2TuCcEubI6Gxj4Eur9GwRx5mMVYwLGiuuypA=";
+  };
+  libjpeg-turbo = {
+    url = "https://github.com/libjpeg-turbo/libjpeg-turbo.git";
+    tag = "2.1.2";
+    hash = "sha256-EjF3SHtMUjnlGpMbc15Q2VZGwUpIDUk/D9XZRrz8i88=";
+  };
+  libk2pdfopt = {
+    url = "https://github.com/koreader/libk2pdfopt.git";
+    rev = "24b7e6bc136667c98feaa1b519a99dd880b05ebe";
+    hash = "sha256-Yf09fkMBtncvbN7ZJRoTTN/H+n+W2+mNAk0qfe1Bjws=";
+  };
+  libpng = {
+    url = "https://github.com/glennrp/libpng.git";
+    tag = "v1.6.37";
+    hash = "sha256-Y4kqabOlWolGSjRnNdrWAp2ZYXeJM5IPL2zeYgjgzHk=";
+  };
+  libunibreak = {
+    url = "https://github.com/adah1972/libunibreak.git";
+    tag = "libunibreak_4_3";
+    hash = "sha256-SO8pq9HORjWMwnSCeawz4CgTtIidEwWCXlxXwK761vM=";
+  };
+  libzmq = {
+    url = "https://github.com/zeromq/libzmq";
+    rev = "883e95b22e0bffffa72312ea1fec76199afbe458";
+    hash = "sha256-DIoduffXly4En235SWXn7efKwOzOmijZH4s1G1VMZNw=";
+  };
+  lj-wpaclient = {
+    url = "https://github.com/koreader/lj-wpaclient.git";
+    rev = "4f95110298b89d80e762215331159657ae36b4ef";
+    hash = "sha256-8W2FAmy3OON6qTJ+kHeCTWpvGrk79rvXjDH+MREBl0Q=";
+  };
+  lodepng = {
+    url = "https://github.com/lvandeve/lodepng.git";
+    rev = "5601b8272a6850b7c5d693dd0c0e16da50be8d8d";
+    hash = "sha256-5Rv8Oa10LmlbFKrat9grWk4cwRVmdj8Dt6IrKnrjxpI=";
+  };
+  lua-htmlparser = {
+    url = "https://github.com/msva/lua-htmlparser";
+    rev = "4f6437ebd123c3e552a595fc818fdd952888fff2";
+    hash = "sha256-OoJQRT08191w6w7yiqd6vALGn2aac6d5U2WkmZdM730=";
+  };
+  luajit = {
+    url = "https://github.com/LuaJIT/LuaJIT";
+    rev = "20aea93915a0d31138cb00e17cc15eb849e3b806";
+    hash = "sha256-ijUHj6aBi2gOfnVe4MqBVUrv+qURxrYGgoeNJvRNvT4=";
+  };
+  lua-rapidjson = {
+    url = "https://github.com/xpol/lua-rapidjson";
+    rev = "242b40c8eaceb0cc43bcab88309736461cac1234";
+    hash = "sha256-eRErWXxU2r7Clvy+DS2huwcGf9Y+7BfVFy/djJjpOVo=";
+  };
+  luasec = {
+    url = "https://github.com/brunoos/luasec";
+    tag = "v1.1.0";
+    hash = "sha256-qduxVKL/jaacspAuiEkLFlcJ42gp/DLuLZ7I24ObLTY=";
+  };
+  luasocket = {
+    url = "https://github.com/diegonehab/luasocket";
+    rev = "5b18e475f38fcf28429b1cc4b17baee3b9793a62";
+    hash = "sha256-oU1yoYGgiVLGTL/5ObOBGEHIxrxyrdEkhSAVqVj1z5w=";
+  };
+  lua-Spore = {
+    url = "https://framagit.org/fperrad/lua-Spore";
+    tag = "0.3.3";
+    hash = "sha256-lk9xThweQvqp3KiW4932osh+UpuG15F/gkrMsxikDUU=";
+  };
+  minizip = {
+    url = "https://github.com/nmoinvaz/minizip";
+    rev = "0b46a2b4ca317b80bc53594688883f7188ac4d08";
+    hash = "sha256-X99bVbX4b04DrTgikhDVp2vjJPc6WFhvcf9245Ce0IA=";
+  };
+  mupdf = {
+    url = "https://github.com/ArtifexSoftware/mupdf.git";
+    tag = "1.13.0";
+    hash = "sha256-EmlIj5ht9sauspug7LlcDtxvBtT69d8szW5NCohVz3c=";
+  };
+  nanosvg = {
+    url = "https://github.com/memononen/nanosvg.git";
+    rev = "3cdd4a9d788695699799b37d492e45e2c3625790";
+    hash = "sha256-Y5oRLkuGZw53ed6KJ0od+R0ay1BvG8e0GdVy1oU7qFM=";
+  };
+  openssh = {
+    url = "https://github.com/openssh/openssh-portable.git";
+    tag = "V_8_6_P1";
+    hash = "sha256-7GeprBVc1fodsjY6BGn3YE8Qd/N20/dznlo+G5t7kFc=";
+  };
+  openssl = {
+    url = "https://github.com/openssl/openssl.git";
+    tag = "OpenSSL_1_1_1l";
+    hash = "sha256-kP+Ef9rYgbbgAUP6bDcQXSWcxsvYDuOsF26SP7dzrS4=";
+  };
+  popen-noshell = {
+    url = "https://github.com/famzah/popen-noshell.git";
+    rev = "e715396a4951ee91c40a98d2824a130f158268bb";
+    hash = "sha256-pOxrnT2S/yIPLa8ddQmOAs/yK625644WpohEDie9zlU=";
+  };
+  sdcv = {
+    url = "https://github.com/Dushistov/sdcv.git";
+    rev = "d054adb37c635ececabc31b147c968a480d1891a";
+    hash = "sha256-lwAP9l3Vg3J9wiXt/hv5aBmkq2DlQT1GIGks3muGOfw=";
+  };
+  tar = {
+    url = "https://git.savannah.gnu.org/git/tar.git";
+    tag = "release_1_32";
+    hash = "sha256-BB/UWRRh8azh9K9LO8lADth4zN+l9zRfsvlCDTCz620=";
+  };
+  tesseract = {
+    url = "https://github.com/tesseract-ocr/tesseract.git";
+    rev = "60176fc5ae5e7f6bdef60c926a4b5ea03de2bfa7";
+    hash = "sha256-l1MNpnFpZ4oN5dzZzEpU3jVSKq9NuQA+iynE1ZyzsYk=";
+  };
+  turbo = {
+    url = "https://github.com/kernelsauce/turbo";
+    tag = "v2.1.3";
+    hash = "sha256-9JQblyePY7kx7KPoFM/A3TDVou+GPOgYjq6szLPN8YA=";
+  };
+  utf8proc = {
+    url = "https://github.com/JuliaStrings/utf8proc.git";
+    tag = "v2.6.1";
+    hash = "sha256-umtOYRD7hzHyKqPbFwI9DkWOJap7ZEAq6jfVP4Jr6YA=";
+  };
+  zstd = {
+    url = "https://github.com/facebook/zstd.git";
+    tag = "v1.5.0";
+    hash = "sha256-FpK/zI6FAbdiYyWMAQALGQ3rkMkNWHNo0BmsarcaG5w=";
+  };
+  zsync2 = {
+    url = "https://github.com/NiLuJe/zsync2.git";
+    rev = "e618d18f6a7cbf350cededa17ddfe8f76bdf0b5c";
+    hash = "sha256-/TDyP2aq7es+1WEEmzv0Fulijr/MWU4cvFZocbh55lY=";
+  };
+}
