From: "Audrey Dutcher" <rhelmot@emotionlabs.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] Fix libncurses-tinfo for cross, add less
Date: Tue, 12 Sep 2023 18:29:49 +0000
Message-ID: <254801.patch.0bea64d56471@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/0bea64d56471dfdd6d8259cf2648b1c24df2fd39
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/libncurses-tinfo.nix | 11 +++++++++--
 .../freebsd/patches/freebsd14/tinfo-host-cc.patch | 15 +++++++++++++++
 2 files changed, 24 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/freebsd14/tinfo-host-cc.patch

diff --git a/pkgs/os-specific/bsd/freebsd/libncurses-tinfo.nix b/pkgs/os-specific/bsd/freebsd/libncurses-tinfo.nix
index aa56f68b71d9..93ea82328504 100644
--- a/pkgs/os-specific/bsd/freebsd/libncurses-tinfo.nix
+++ b/pkgs/os-specific/bsd/freebsd/libncurses-tinfo.nix
@@ -1,9 +1,16 @@
-{ mkDerivation, lib, stdenv, ...}:
+{ mkDerivation, pkgsBuildBuild, patchesRoot, ...}:
 mkDerivation {
   path = "lib/ncurses/tinfo";
   extraPaths = ["lib/ncurses" "contrib/ncurses" "lib/Makefile.inc"];
+  patches = /${patchesRoot}/tinfo-host-cc.patch;
+  CC_HOST = "${pkgsBuildBuild.clang}/bin/clang";
   MK_TESTS = "no";
-  preBuild = lib.optionalString stdenv.cc.isClang ''
+  preBuild = ''
     export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T"
+    make $makeFlags "CFLAGS=-D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -I$BSDSRCDIR/contrib/ncurses/ncurses -I$BSDSRCDIR/contrib/ncurses/include -I." ncurses_dll.h make_hash make_keys
   '';
+
+  #makeFlags = [
+  #  "STRIP=-s" # flag to install, not command
+  #] ++ lib.optional (!stdenv.hostPlatform.isFreeBSD) "MK_WERROR=no";
 }
diff --git a/pkgs/os-specific/bsd/freebsd/patches/freebsd14/tinfo-host-cc.patch b/pkgs/os-specific/bsd/freebsd/patches/freebsd14/tinfo-host-cc.patch
new file mode 100644
index 000000000000..6446322a8a0a
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/freebsd14/tinfo-host-cc.patch
@@ -0,0 +1,15 @@
+--- a/lib/ncurses/tinfo/Makefile	2023-12-26 23:02:07.827892619 -0800
++++ b/lib/ncurses/tinfo/Makefile	2023-12-26 23:01:24.175546100 -0800
+@@ -282,10 +282,10 @@
+ build-tools: make_hash make_keys
+ 
+ make_keys: make_keys.c names.c ncurses_def.h ${HEADERS} ${BUILD_TOOLS_META}
+-	${CC:N${CCACHE_BIN}} -o $@ ${CFLAGS} ${NCURSES_DIR}/ncurses/tinfo/make_keys.c
++	${CC_HOST:N${CCACHE_BIN}} -o $@ ${CFLAGS} ${NCURSES_DIR}/ncurses/tinfo/make_keys.c
+ 
+ make_hash: make_hash.c hashsize.h ncurses_def.h ${HEADERS} ${BUILD_TOOLS_META}
+-	${CC:N${CCACHE_BIN}} -o $@ ${CFLAGS} -DMAIN_PROGRAM \
++	${CC_HOST:N${CCACHE_BIN}} -o $@ ${CFLAGS} -DMAIN_PROGRAM \
+ 		${NCURSES_DIR}/ncurses/tinfo/make_hash.c
+ .endif
+ .if ${MK_DIRDEPS_BUILD} == "yes" && ${MACHINE} != "host"
