From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/37] libglvnd: use meson and fix static build
Date: Sun, 29 Aug 2021 17:59:35 +0000
Message-ID: <136107.patch.292a04ebd60a@nixpkgs.nixlore.dev>
In-Reply-To: <136107@nixpkgs.nixlore.dev>
References: <136107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136107/commits/292a04ebd60ab0567c91c272280b1dcc255823d2
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libglvnd/default.nix            | 36 +++++++++++--------
 .../libraries/libglvnd/nm-path-option.patch   | 25 +++++++++++++
 2 files changed, 47 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/development/libraries/libglvnd/nm-path-option.patch

diff --git a/pkgs/development/libraries/libglvnd/default.nix b/pkgs/development/libraries/libglvnd/default.nix
index 65d0651ed415..352b248246dd 100644
--- a/pkgs/development/libraries/libglvnd/default.nix
+++ b/pkgs/development/libraries/libglvnd/default.nix
@@ -1,6 +1,6 @@
 { stdenv, lib, fetchFromGitLab
-, autoreconfHook, pkg-config, python3, addOpenGLRunpath
-, libX11, libXext, xorgproto
+, meson, ninja, pkg-config, python3, addOpenGLRunpath, libxcb
+, libX11, libXext, xorgproto, libXau, libXdmcp, mesonShlibsToStaticHook
 }:
 
 stdenv.mkDerivation rec {
@@ -15,16 +15,22 @@ stdenv.mkDerivation rec {
     sha256 = "0gjk6m3gkdm12bmih2jflp0v5s1ibkixk7mrzrk0cj884m3hy1z6";
   };
 
-  nativeBuildInputs = [ autoreconfHook pkg-config python3 addOpenGLRunpath ];
-  buildInputs = [ libX11 libXext xorgproto ];
+  patches = [ ./nm-path-option.patch ];
 
-  postPatch = lib.optionalString stdenv.isDarwin ''
+  nativeBuildInputs = [ meson ninja pkg-config python3 addOpenGLRunpath ]
+    ++ lib.optional stdenv.hostPlatform.isStatic mesonShlibsToStaticHook;
+  buildInputs = [ libX11 libXext xorgproto libxcb libXau libXdmcp ];
+
+  postPatch = ''
+    substituteInPlace meson.build \
+      --replace "subdir('tests')" ""
+  '' + lib.optionalString stdenv.isDarwin ''
     substituteInPlace src/GLX/Makefile.am \
-      --replace "-Wl,-Bsymbolic " ""
+    --replace "-Wl,-Bsymbolic " ""
     substituteInPlace src/EGL/Makefile.am \
-      --replace "-Wl,-Bsymbolic " ""
+    --replace "-Wl,-Bsymbolic " ""
     substituteInPlace src/GLdispatch/Makefile.am \
-      --replace "-Xlinker --version-script=$(VERSION_SCRIPT)" "-Xlinker"
+    --replace "-Xlinker --version-script=$(VERSION_SCRIPT)" "-Xlinker"
   '';
 
   NIX_CFLAGS_COMPILE = toString ([
@@ -35,11 +41,13 @@ stdenv.mkDerivation rec {
     "-Wno-error=array-bounds"
   ] ++ lib.optional stdenv.cc.isClang "-Wno-error");
 
-  configureFlags  = []
-    # Indirectly: https://bugs.freedesktop.org/show_bug.cgi?id=35268
-    ++ lib.optional stdenv.hostPlatform.isMusl "--disable-tls"
-    # Remove when aarch64-darwin asm support is upstream: https://gitlab.freedesktop.org/glvnd/libglvnd/-/issues/216
-    ++ lib.optional (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) "--disable-asm";
+  NIX_LDFLAGS = "-lxcb -lXau -lXdmcp";
+
+  mesonFlags  = [ "-Dnm-path=${stdenv.cc.targetPrefix}nm" ]
+  # Indirectly: https://bugs.freedesktop.org/show_bug.cgi?id=35268
+  ++ lib.optional stdenv.hostPlatform.isMusl "-Dtls=disabled"
+  # Remove when aarch64-darwin asm support is upstream: https://gitlab.freedesktop.org/glvnd/libglvnd/-/issues/216
+  ++ lib.optional (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) "-Dasm=disabled";
 
   outputs = [ "out" "dev" ];
 
@@ -65,6 +73,6 @@ stdenv.mkDerivation rec {
     # https://gitlab.freedesktop.org/glvnd/libglvnd#libglvnd:
     license = with licenses; [ mit bsd1 bsd3 gpl3Only asl20 ];
     platforms = platforms.linux ++ platforms.darwin;
-    maintainers = with maintainers; [ primeos ];
+    maintainers = with maintainers; [ primeos shamilton ];
   };
 }
diff --git a/pkgs/development/libraries/libglvnd/nm-path-option.patch b/pkgs/development/libraries/libglvnd/nm-path-option.patch
new file mode 100644
index 000000000000..3ec16cfd2e4d
--- /dev/null
+++ b/pkgs/development/libraries/libglvnd/nm-path-option.patch
@@ -0,0 +1,25 @@
+diff -ur a/meson.build b/meson.build
+--- a/meson.build	2021-07-28 15:08:35.490095306 +0200
++++ b/meson.build	2021-07-28 15:26:30.108102819 +0200
+@@ -37,7 +37,7 @@
+ cc = meson.get_compiler('c')
+ prog_py = import('python').find_installation()
+ files_symbols_check = files('bin/symbols-check.py')
+-prog_nm = find_program('nm')
++prog_nm = find_program(get_option('nm-path'))
+ 
+ message('Host CPU family: @0@'.format(host_machine.cpu_family()))
+ message('Host CPU: @0@'.format(host_machine.cpu()))
+diff -ur a/meson_options.txt b/meson_options.txt
+--- a/meson_options.txt	2021-07-28 15:08:35.490095306 +0200
++++ b/meson_options.txt	2021-07-28 15:26:50.876044187 +0200
+@@ -80,3 +80,9 @@
+   type : 'feature',
+   description : 'Allow vendor libraries to patch OpenGL entrypoint functions.'
+ )
++option(
++  'nm-path',
++  type : 'string',
++  description : 'path to nm',
++  value : 'nm'
++)
