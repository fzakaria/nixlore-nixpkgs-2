From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/41] disable sdcv temporarily
Date: Mon, 20 Jun 2022 12:25:46 +0000
Message-ID: <178320.patch.ace50f0154f7@nixpkgs.nixlore.dev>
In-Reply-To: <178320@nixpkgs.nixlore.dev>
References: <178320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178320/commits/ace50f0154f7e69a10f9596c9de70c4a48f4b352
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/koreader/default.nix   |  3 ++
 .../misc/koreader/patches/disable-sdcv.patch  | 33 +++++++++++++++++++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/applications/misc/koreader/patches/disable-sdcv.patch

diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
index 07dc59f9a1e7..566592f88bd0 100644
--- a/pkgs/applications/misc/koreader/default.nix
+++ b/pkgs/applications/misc/koreader/default.nix
@@ -113,6 +113,9 @@ in stdenv.mkDerivation {
     # for merging, but at the moment it can't find luajson, and I
     # can't seem to get the build process to use the one from nixpkgs.
     ./patches/omit-lua-spore.patch
+
+    # had to disable sdcv; will re-enable soon
+    ./patches/disable-sdcv.patch
   ];
 
   postPatch =
diff --git a/pkgs/applications/misc/koreader/patches/disable-sdcv.patch b/pkgs/applications/misc/koreader/patches/disable-sdcv.patch
new file mode 100644
index 000000000000..a215fe80c205
--- /dev/null
+++ b/pkgs/applications/misc/koreader/patches/disable-sdcv.patch
@@ -0,0 +1,33 @@
+diff --git a/Makefile b/Makefile
+index f8d8cefb..d884f77d 100644
+--- a/base/Makefile
++++ b/base/Makefile
+@@ -27,7 +27,6 @@ all: $(OUTPUT_DIR)/libs $(if $(ANDROID),,$(LUAJIT)) \
+ 		$(LUA_SPORE_ROCK) \
+ 		$(if $(ANDROID),$(LPEG_DYNLIB) $(LPEG_RE),) \
+ 		$(if $(WIN32),,$(ZMQ_LIB) $(CZMQ_LIB)) \
+-		$(if $(WIN32),,$(OUTPUT_DIR)/sdcv) \
+ 		$(if $(MACOS),$(OUTPUT_DIR)/koreader,) \
+ 		$(if $(MACOS),$(SDL2_LIB),) \
+ 		$(if $(or $(CERVANTES),$(KINDLE),$(KOBO)),$(OUTPUT_DIR)/dropbear,) \
+@@ -42,7 +41,6 @@ all: $(OUTPUT_DIR)/libs $(if $(ANDROID),,$(LUAJIT)) \
+ 		$(if $(or $(CERVANTES),$(KINDLE),$(KOBO),$(POCKETBOOK),$(REMARKABLE),$(SONY_PRSTUX)),$(OUTPUT_DIR)/zsync2,)
+ ifeq ($(DO_STRIP),1)
+ 	STRIP_FILES="\
+-		$(if $(WIN32),,$(OUTPUT_DIR)/sdcv) \
+ 		$(if $(or $(ANDROID),$(DARWIN),$(WIN32)),,$(OUTPUT_DIR)/tar) \
+ 		$(if $(or $(CERVANTES),$(KINDLE),$(KOBO)),$(OUTPUT_DIR)/dropbear,) \
+ 		$(if $(or $(CERVANTES),$(KINDLE),$(KOBO)),$(OUTPUT_DIR)/sftp-server,) \
+diff --git a/Makefile.defs b/Makefile.defs
+index 26febdef..d9b8922a 100644
+--- a/base/Makefile.defs
++++ b/base/Makefile.defs
+@@ -968,7 +968,7 @@ CMAKE_THIRDPARTY_LIBS := $(CMAKE_THIRDPARTY_LIBS),libk2pdfopt,tesseract,leptonic
+ CMAKE_THIRDPARTY_LIBS := $(CMAKE_THIRDPARTY_LIBS),lj-wpaclient
+ CMAKE_THIRDPARTY_LIBS := $(CMAKE_THIRDPARTY_LIBS),lua-htmlparser,lua-rapidjson,lua-Spore,luasec,luasocket,libffi,glib,lodepng,minizip
+ CMAKE_THIRDPARTY_LIBS := $(CMAKE_THIRDPARTY_LIBS),djvulibre,mupdf,freetype2,harfbuzz,giflib,libpng,zlib
+-CMAKE_THIRDPARTY_LIBS := $(CMAKE_THIRDPARTY_LIBS),tar,sdcv,libiconv,gettext,libjpeg-turbo,popen-noshell,sqlite
++CMAKE_THIRDPARTY_LIBS := $(CMAKE_THIRDPARTY_LIBS),tar,libiconv,gettext,libjpeg-turbo,popen-noshell,sqlite
+ CMAKE_THIRDPARTY_LIBS := $(CMAKE_THIRDPARTY_LIBS),openssl,dropbear,openssh
+ CMAKE_THIRDPARTY_LIBS := $(CMAKE_THIRDPARTY_LIBS),curl,zsync2
+ CMAKE_THIRDPARTY_LIBS := $(CMAKE_THIRDPARTY_LIBS),fbink
