From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netatalk: refactor
Date: Tue, 15 Nov 2022 22:27:39 +0000
Message-ID: <201385.patch.3a98554ce62a@nixpkgs.nixlore.dev>
In-Reply-To: <201385@nixpkgs.nixlore.dev>
References: <201385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201385/commits/3a98554ce62a76c1dbe8aecdb5479084148dd818
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../filesystems/netatalk/000-no-suid.patch    | 11 ++++
 .../001-omit-localstatedir-creation.patch     | 19 ++++++
 pkgs/tools/filesystems/netatalk/default.nix   | 61 ++++++++++++++-----
 pkgs/tools/filesystems/netatalk/no-suid.patch | 11 ----
 .../netatalk/omitLocalstatedirCreation.patch  | 19 ------
 5 files changed, 76 insertions(+), 45 deletions(-)
 create mode 100644 pkgs/tools/filesystems/netatalk/000-no-suid.patch
 create mode 100644 pkgs/tools/filesystems/netatalk/001-omit-localstatedir-creation.patch
 delete mode 100644 pkgs/tools/filesystems/netatalk/no-suid.patch
 delete mode 100644 pkgs/tools/filesystems/netatalk/omitLocalstatedirCreation.patch

diff --git a/pkgs/tools/filesystems/netatalk/000-no-suid.patch b/pkgs/tools/filesystems/netatalk/000-no-suid.patch
new file mode 100644
index 000000000000..194c1f5fac9f
--- /dev/null
+++ b/pkgs/tools/filesystems/netatalk/000-no-suid.patch
@@ -0,0 +1,11 @@
+diff --git a/bin/afppasswd/Makefile.am b/bin/afppasswd/Makefile.am
+index 578eac1..d17aa22 100644
+--- a/bin/afppasswd/Makefile.am
++++ b/bin/afppasswd/Makefile.am
+@@ -16,5 +16,5 @@ AM_CFLAGS = @SSL_CFLAGS@ -I$(top_srcdir)/sys \
+ 
+ install-exec-hook:
+ if HAVE_OPENSSL
+-	chmod u+s $(DESTDIR)$(bindir)/afppasswd
++#	chmod u+s $(DESTDIR)$(bindir)/afppasswd
+ endif
diff --git a/pkgs/tools/filesystems/netatalk/001-omit-localstatedir-creation.patch b/pkgs/tools/filesystems/netatalk/001-omit-localstatedir-creation.patch
new file mode 100644
index 000000000000..01c4ee9ba478
--- /dev/null
+++ b/pkgs/tools/filesystems/netatalk/001-omit-localstatedir-creation.patch
@@ -0,0 +1,19 @@
+diff --git a/config/Makefile.am b/config/Makefile.am
+index c98a2ab..58b7f0a 100644
+--- a/config/Makefile.am
++++ b/config/Makefile.am
+@@ -36,10 +36,10 @@ endif
+ #
+ 
+ install-data-local: install-config-files
+-	mkdir -pm 0755 $(DESTDIR)$(localstatedir)/netatalk/
+-	mkdir -pm 0755 $(DESTDIR)$(localstatedir)/netatalk/CNID/
+-	$(INSTALL_DATA) $(srcdir)/README $(DESTDIR)$(localstatedir)/netatalk/
+-	$(INSTALL_DATA) $(srcdir)/README $(DESTDIR)$(localstatedir)/netatalk/CNID/
++#	mkdir -pm 0755 $(DESTDIR)$(localstatedir)/netatalk/
++#	mkdir -pm 0755 $(DESTDIR)$(localstatedir)/netatalk/CNID/
++#	$(INSTALL_DATA) $(srcdir)/README $(DESTDIR)$(localstatedir)/netatalk/
++#	$(INSTALL_DATA) $(srcdir)/README $(DESTDIR)$(localstatedir)/netatalk/CNID/
+ 
+ uninstall-local:
+ 	@for f in $(CONFFILES) $(GENFILES); do \
diff --git a/pkgs/tools/filesystems/netatalk/default.nix b/pkgs/tools/filesystems/netatalk/default.nix
index dec473965460..07bab154f09a 100644
--- a/pkgs/tools/filesystems/netatalk/default.nix
+++ b/pkgs/tools/filesystems/netatalk/default.nix
@@ -1,19 +1,35 @@
-{ fetchurl, lib, stdenv, autoreconfHook, pkg-config, perl, python3, db
-, libgcrypt, avahi, libiconv, pam, openssl, acl, ed, libtirpc, libevent
-, fetchpatch }:
+{ lib
+, stdenv
+, fetchurl
+, fetchpatch
+, acl
+, autoreconfHook
+, avahi
+, db
+, ed
+, libevent
+, libgcrypt
+, libiconv
+, libtirpc
+, openssl
+, pam
+, perl
+, pkg-config
+, python3
+}:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "netatalk";
   version = "3.1.13";
 
   src = fetchurl {
-    url = "mirror://sourceforge/netatalk/netatalk/netatalk-${version}.tar.bz2";
-    sha256 = "0pg0slvvvq3l6f5yjz9ybijg4i6rs5a6c8wcynaasf8vzsyadbc9";
+    url = "mirror://sourceforge/netatalk/netatalk/netatalk-${finalAttrs.version}.tar.bz2";
+    hash = "sha256-ia2mvP4bOa2U9YwjZlTR2UTyZFw+femLM3TgvTfV4F0=";
   };
 
   patches = [
-    ./no-suid.patch
-    ./omitLocalstatedirCreation.patch
+    ./000-no-suid.patch
+    ./001-omit-localstatedir-creation.patch
     (fetchpatch {
       name = "make-afpstats-python3-compatible.patch";
       url = "https://github.com/Netatalk/Netatalk/commit/916b515705cf7ba28dc53d13202811c6e1fe6a9e.patch";
@@ -84,9 +100,24 @@ stdenv.mkDerivation rec {
     done
   '';
 
-  nativeBuildInputs = [ autoreconfHook pkg-config perl python3 python3.pkgs.wrapPython ];
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    perl
+    python3
+    python3.pkgs.wrapPython
+  ];
 
-  buildInputs = [ db libgcrypt avahi libiconv pam openssl acl libevent ];
+  buildInputs = [
+    acl
+    avahi
+    db
+    libevent
+    libgcrypt
+    libiconv
+    openssl
+    pam
+  ];
 
   configureFlags = [
     "--with-bdb=${db.dev}"
@@ -119,11 +150,11 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  meta = {
+  meta = with lib; {
     description = "Apple Filing Protocol Server";
     homepage = "http://netatalk.sourceforge.net/";
-    license = lib.licenses.gpl3;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ jcumming ];
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ jcumming ];
   };
-}
+})
diff --git a/pkgs/tools/filesystems/netatalk/no-suid.patch b/pkgs/tools/filesystems/netatalk/no-suid.patch
deleted file mode 100644
index 194c1f5fac9f..000000000000
--- a/pkgs/tools/filesystems/netatalk/no-suid.patch
+++ /dev/null
@@ -1,11 +0,0 @@
-diff --git a/bin/afppasswd/Makefile.am b/bin/afppasswd/Makefile.am
-index 578eac1..d17aa22 100644
---- a/bin/afppasswd/Makefile.am
-+++ b/bin/afppasswd/Makefile.am
-@@ -16,5 +16,5 @@ AM_CFLAGS = @SSL_CFLAGS@ -I$(top_srcdir)/sys \
- 
- install-exec-hook:
- if HAVE_OPENSSL
--	chmod u+s $(DESTDIR)$(bindir)/afppasswd
-+#	chmod u+s $(DESTDIR)$(bindir)/afppasswd
- endif
diff --git a/pkgs/tools/filesystems/netatalk/omitLocalstatedirCreation.patch b/pkgs/tools/filesystems/netatalk/omitLocalstatedirCreation.patch
deleted file mode 100644
index 01c4ee9ba478..000000000000
--- a/pkgs/tools/filesystems/netatalk/omitLocalstatedirCreation.patch
+++ /dev/null
@@ -1,19 +0,0 @@
-diff --git a/config/Makefile.am b/config/Makefile.am
-index c98a2ab..58b7f0a 100644
---- a/config/Makefile.am
-+++ b/config/Makefile.am
-@@ -36,10 +36,10 @@ endif
- #
- 
- install-data-local: install-config-files
--	mkdir -pm 0755 $(DESTDIR)$(localstatedir)/netatalk/
--	mkdir -pm 0755 $(DESTDIR)$(localstatedir)/netatalk/CNID/
--	$(INSTALL_DATA) $(srcdir)/README $(DESTDIR)$(localstatedir)/netatalk/
--	$(INSTALL_DATA) $(srcdir)/README $(DESTDIR)$(localstatedir)/netatalk/CNID/
-+#	mkdir -pm 0755 $(DESTDIR)$(localstatedir)/netatalk/
-+#	mkdir -pm 0755 $(DESTDIR)$(localstatedir)/netatalk/CNID/
-+#	$(INSTALL_DATA) $(srcdir)/README $(DESTDIR)$(localstatedir)/netatalk/
-+#	$(INSTALL_DATA) $(srcdir)/README $(DESTDIR)$(localstatedir)/netatalk/CNID/
- 
- uninstall-local:
- 	@for f in $(CONFFILES) $(GENFILES); do \
