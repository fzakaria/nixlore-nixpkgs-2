From: "Arthur Gautier" <baloo@superbaloo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libselinux: fixup musl support
Date: Sat, 22 Aug 2020 17:30:25 +0000
Message-ID: <96016.patch.e64524cc18b3@nixpkgs.nixlore.dev>
In-Reply-To: <96016@nixpkgs.nixlore.dev>
References: <96016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96016/commits/e64524cc18b30f61c3e8f2e5eddfeb362e653cd5
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Arthur Gautier <baloo@superbaloo.net>
---
 pkgs/os-specific/linux/libselinux/default.nix |  8 +++-
 .../os-specific/linux/libselinux/static.patch | 45 +++++++++++++++++++
 2 files changed, 51 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/os-specific/linux/libselinux/static.patch

diff --git a/pkgs/os-specific/linux/libselinux/default.nix b/pkgs/os-specific/linux/libselinux/default.nix
index 741c51e2233b..cf303bbc500c 100644
--- a/pkgs/os-specific/linux/libselinux/default.nix
+++ b/pkgs/os-specific/linux/libselinux/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
   version = "2.9";
   inherit (libsepol) se_release se_url;
 
-  outputs = [ "bin" "out" "dev" "man" ] ++ optional enablePython "py";
+  outputs = [ "bin" "out" "dev" "man" ] ++ optional (!stdenv.hostPlatform.isMusl && enablePython) "py";
 
   src = fetchurl {
     url = "${se_url}/${se_release}/libselinux-${version}.tar.gz";
@@ -43,7 +43,11 @@ stdenv.mkDerivation rec {
     "LIBSEPOLA=${stdenv.lib.getLib libsepol}/lib/libsepol.a"
   ];
 
-  installTargets = [ "install" ] ++ optional enablePython "install-pywrap";
+  installTargets = [ "install" ] ++ optional (!stdenv.hostPlatform.isMusl && enablePython) "install-pywrap";
+
+  patches = stdenv.lib.optional stdenv.hostPlatform.isMusl [
+    ./static.patch
+  ];
 
   meta = removeAttrs libsepol.meta ["outputsToInstall"] // {
     description = "SELinux core library";
diff --git a/pkgs/os-specific/linux/libselinux/static.patch b/pkgs/os-specific/linux/libselinux/static.patch
new file mode 100644
index 000000000000..3ec0903e46b8
--- /dev/null
+++ b/pkgs/os-specific/linux/libselinux/static.patch
@@ -0,0 +1,45 @@
+diff -Nur a/Makefile b/Makefile
+--- a/Makefile	2019-03-15 10:32:30.000000000 +0000
++++ b/Makefile	2020-04-12 15:47:01.191052556 +0000
+@@ -42,7 +42,14 @@
+ 
+ all install relabel clean distclean indent:
+ 	@for subdir in $(SUBDIRS); do \
+-		(cd $$subdir && $(MAKE) $@) || exit 1; \
++		(cd $$subdir && (\
++			if [ -f Makefile.static ]; then \
++				echo "going static";\
++				$(MAKE) -f Makefile.static $@-static;\
++			else \
++				$(MAKE) $@;\
++		       	fi)\
++		) || exit 1; \
+ 	done
+ 
+ swigify: all
+diff -Nur a/src/Makefile.static b/src/Makefile.static
+--- a/src/Makefile.static	1970-01-01 00:00:00.000000000 +0000
++++ b/src/Makefile.static	2020-04-12 19:12:42.544815230 +0000
+@@ -0,0 +1,9 @@
++include Makefile
++
++all-static: $(LIBA) $(LIBPC)
++
++install-static: all-static
++	test -d $(DESTDIR)$(LIBDIR) || install -m 755 -d $(DESTDIR)$(LIBDIR)
++	install -m 644 $(LIBA) $(DESTDIR)$(LIBDIR)
++	test -d $(DESTDIR)$(LIBDIR)/pkgconfig || install -m 755 -d $(DESTDIR)$(LIBDIR)/pkgconfig
++	install -m 644 $(LIBPC) $(DESTDIR)$(LIBDIR)/pkgconfig
+
+diff -Nur a/utils/Makefile b/utils/Makefile
+--- a/utils/Makefile	2019-03-15 10:32:30.000000000 +0000
++++ b/utils/Makefile	2020-04-12 16:42:34.525010814 +0000
+@@ -45,7 +45,7 @@
+ 
+ override CFLAGS += -I../include -D_GNU_SOURCE $(DISABLE_FLAGS) $(PCRE_CFLAGS)
+ override LDFLAGS += -L../src
+-override LDLIBS += -lselinux
++override LDLIBS += ../src/libselinux.a $(LIBSEPOLA) $(PCRE_LDLIBS)
+ PCRE_LDLIBS ?= -lpcre
+ 
+ ifeq ($(ANDROID_HOST),y)
