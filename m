From: "Neil Mayhew" <nix@neil.mayhew.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libossp-uuid: Fix build error on pkgsCross.mingw32
Date: Fri, 13 Oct 2023 02:43:17 +0000
Message-ID: <260806.patch.302eeaa92109@nixpkgs.nixlore.dev>
In-Reply-To: <260806@nixpkgs.nixlore.dev>
References: <260806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260806/commits/302eeaa92109148d78bd06ffa346227b2ad9bc4b
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libossp-uuid/default.nix        |  2 +-
 .../libossp-uuid/mingw-install-error.patch    | 34 +++++++++++++++++++
 2 files changed, 35 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/libraries/libossp-uuid/mingw-install-error.patch

diff --git a/pkgs/development/libraries/libossp-uuid/default.nix b/pkgs/development/libraries/libossp-uuid/default.nix
index a283df1bbaea..6b63970d8230 100644
--- a/pkgs/development/libraries/libossp-uuid/default.nix
+++ b/pkgs/development/libraries/libossp-uuid/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
     "ac_cv_va_copy=yes"
   ] ++ lib.optional stdenv.isFreeBSD "--with-pic";
 
-  patches = [ ./shtool.patch ];
+  patches = [ ./shtool.patch ./mingw-install-error.patch ];
 
   meta = with lib; {
     homepage = "http://www.ossp.org/pkg/lib/uuid/";
diff --git a/pkgs/development/libraries/libossp-uuid/mingw-install-error.patch b/pkgs/development/libraries/libossp-uuid/mingw-install-error.patch
new file mode 100644
index 000000000000..88a7564a8ba2
--- /dev/null
+++ b/pkgs/development/libraries/libossp-uuid/mingw-install-error.patch
@@ -0,0 +1,34 @@
+From b1274301c8276954d1960c8db880fc9c3e659216 Mon Sep 17 00:00:00 2001
+From: Neil Mayhew <neil@mayhew.name>
+Date: Thu, 12 Oct 2023 12:48:35 -0600
+Subject: [PATCH] Fix install error on MinGW
+Content-Type: text/plain; charset=utf-8
+
+---
+ Makefile.in | 3 ++-
+ 1 file changed, 2 insertions(+), 1 deletion(-)
+
+diff --git a/Makefile.in b/Makefile.in
+index d28f4be..fa361d5 100644
+--- a/Makefile.in
++++ b/Makefile.in
+@@ -56,6 +56,7 @@ CP          = cp
+ RMDIR       = rmdir
+ SHTOOL      = $(S)/shtool
+ LIBTOOL     = $(C)/libtool
++EXEEXT      = @EXEEXT@
+ TRUE        = true
+ POD2MAN     = pod2man
+ PERL        = @PERL@
+@@ -253,7 +254,7 @@ install:
+ 	-@if [ ".$(WITH_CXX)" = .yes ]; then \
+ 	    $(LIBTOOL) --mode=install $(SHTOOL) install -c -m 644 $(CXX_NAME) $(DESTDIR)$(libdir)/; \
+ 	fi
+-	@$(LIBTOOL) --mode=install $(SHTOOL) install -c -s -m 755 uuid $(DESTDIR)$(bindir)/
++	@$(LIBTOOL) --mode=install $(SHTOOL) install -c -s -m 755 $(PRG_NAME)$(EXEEXT) $(DESTDIR)$(bindir)/
+ 	$(SHTOOL) install -c -m 644 $(S)/uuid.1 $(DESTDIR)$(mandir)/man1/
+ 	-@if [ ".$(WITH_PERL)" = .yes ]; then \
+ 	    (cd $(S)/perl && $(MAKE) $(MFLAGS) install DESTDIR=$(DESTDIR)); \
+-- 
+2.42.0
+
