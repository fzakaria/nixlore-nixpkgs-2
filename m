From: "Arthur Gautier" <baloo@superbaloo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsepol: fixup static compilation
Date: Sat, 22 Aug 2020 17:29:13 +0000
Message-ID: <96015.patch.1ec7c5f788e7@nixpkgs.nixlore.dev>
In-Reply-To: <96015@nixpkgs.nixlore.dev>
References: <96015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96015/commits/1ec7c5f788e784113f20f78c6612be5e609f33cb
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Arthur Gautier <baloo@superbaloo.net>
---
 pkgs/os-specific/linux/libsepol/default.nix  |  6 +++++
 pkgs/os-specific/linux/libsepol/static.patch | 24 ++++++++++++++++++++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/os-specific/linux/libsepol/static.patch

diff --git a/pkgs/os-specific/linux/libsepol/default.nix b/pkgs/os-specific/linux/libsepol/default.nix
index 497961af11b4..843b76280dac 100644
--- a/pkgs/os-specific/linux/libsepol/default.nix
+++ b/pkgs/os-specific/linux/libsepol/default.nix
@@ -23,10 +23,16 @@ stdenv.mkDerivation rec {
     "MAN3DIR=$(man)/share/man/man3"
     "MAN8DIR=$(man)/share/man/man8"
     "SHLIBDIR=$(out)/lib"
+  ] ++ stdenv.lib.optional stdenv.hostPlatform.isMusl [
+    "-f" "Makefile.static"
   ];
 
   NIX_CFLAGS_COMPILE = "-Wno-error";
 
+  patches = stdenv.lib.optional stdenv.hostPlatform.isMusl [
+    ./static.patch
+  ];
+
   passthru = { inherit se_release se_url; };
 
   meta = with stdenv.lib; {
diff --git a/pkgs/os-specific/linux/libsepol/static.patch b/pkgs/os-specific/linux/libsepol/static.patch
new file mode 100644
index 000000000000..f48ccdb6faf5
--- /dev/null
+++ b/pkgs/os-specific/linux/libsepol/static.patch
@@ -0,0 +1,24 @@
+diff -Nur a/Makefile.static b/Makefile.static
+--- a/Makefile.static	1970-01-01 00:00:00.000000000 +0000
++++ b/Makefile.static	2020-04-12 14:32:40.701684751 +0000
+@@ -0,0 +1,9 @@
++all:
++	$(MAKE) -f Makefile.static -C src all-static
++	$(MAKE) -C utils all
++
++install:
++	$(MAKE) -C include install
++	$(MAKE) -f Makefile.static -C src install-static
++	$(MAKE) -C utils install
++	$(MAKE) -C man install
+diff -Nur a/src/Makefile.static b/src/Makefile.static
+--- a/src/Makefile.static	1970-01-01 00:00:00.000000000 +0000
++++ b/src/Makefile.static	2020-04-12 14:30:00.131285362 +0000
+@@ -0,0 +1,7 @@
++include Makefile
++
++all-static: $(LIBA)
++
++install-static: all-static
++	test -d $(DESTDIR)$(LIBDIR) || install -m 755 -d $(DESTDIR)$(LIBDIR)
++	install -m 644 $(LIBA) $(DESTDIR)$(LIBDIR)
