From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <stan.pitucha@envato.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vapoursynth: fix darwin build
Date: Fri, 02 Sep 2022 11:52:39 +0000
Message-ID: <189446.patch.503425b2871e@nixpkgs.nixlore.dev>
In-Reply-To: <189446@nixpkgs.nixlore.dev>
References: <189446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189446/commits/503425b2871e770c7d7228bb74fd43910f5c41ed
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vapoursynth/darwin-weak-function-flag.patch     | 13 +++++++++++++
 pkgs/development/libraries/vapoursynth/default.nix  |  5 ++++-
 2 files changed, 17 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/libraries/vapoursynth/darwin-weak-function-flag.patch

diff --git a/pkgs/development/libraries/vapoursynth/darwin-weak-function-flag.patch b/pkgs/development/libraries/vapoursynth/darwin-weak-function-flag.patch
new file mode 100644
index 000000000000..5a131cb88b49
--- /dev/null
+++ b/pkgs/development/libraries/vapoursynth/darwin-weak-function-flag.patch
@@ -0,0 +1,13 @@
+diff --git a/Makefile.am b/Makefile.am
+index c4d51382..b51f5971 100644
+--- a/Makefile.am
++++ b/Makefile.am
+@@ -88,7 +88,7 @@ pkginclude_HEADERS = include/VapourSynth.h \
+ 
+ pkgconfig_DATA += pc/vapoursynth.pc
+ 
+-libvapoursynth_la_LDFLAGS = -no-undefined -avoid-version $(UNDEFINEDLDFLAGS)
++libvapoursynth_la_LDFLAGS = -no-undefined -avoid-version -Wl,-U,_VSLoadPluginsNix $(UNDEFINEDLDFLAGS)
+ libvapoursynth_la_CPPFLAGS = $(PTHREAD_CFLAGS) $(ZIMG_CFLAGS) -DVS_PATH_PLUGINDIR='"$(PLUGINDIR)"'
+ libvapoursynth_la_LIBADD = $(PTHREAD_LIBS) $(ZIMG_LIBS) $(DLOPENLIB)
+ 
diff --git a/pkgs/development/libraries/vapoursynth/default.nix b/pkgs/development/libraries/vapoursynth/default.nix
index b0f8f5edd30b..74d77a18ec0e 100644
--- a/pkgs/development/libraries/vapoursynth/default.nix
+++ b/pkgs/development/libraries/vapoursynth/default.nix
@@ -17,6 +17,10 @@ stdenv.mkDerivation rec {
 
   patches = [
     ./0001-Call-weak-function-to-allow-adding-preloaded-plugins.patch
+  ] ++ lib.optionals stdenv.isDarwin [
+    # For darwin/clang it's not enough to mark the function import as weak. It
+    # has to be explicitly declared that way to the linker.
+    ./darwin-weak-function-flag.patch
   ];
 
   nativeBuildInputs = [ pkg-config autoreconfHook makeWrapper ];
@@ -50,7 +54,6 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
-    broken = stdenv.isDarwin;
     description = "A video processing framework with the future in mind";
     homepage    = "http://www.vapoursynth.com/";
     license     = licenses.lgpl21;
