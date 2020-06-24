From: "betaboon" <betaboon@0x80.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnsmasq: fix cross-compilation
Date: Wed, 24 Jun 2020 16:59:12 +0000
Message-ID: <91422.patch.65ce697d10fa@nixpkgs.nixlore.dev>
In-Reply-To: <91422@nixpkgs.nixlore.dev>
References: <91422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91422/commits/65ce697d10fa14bdb4beb87dcbd0d4e247bff0b8
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/dnsmasq/default.nix     |  4 ++
 .../dnsmasq/makefile-defaults.patch           | 55 +++++++++++++++++++
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/tools/networking/dnsmasq/makefile-defaults.patch

diff --git a/pkgs/tools/networking/dnsmasq/default.nix b/pkgs/tools/networking/dnsmasq/default.nix
index 055f92141b29..7f1f73603f48 100644
--- a/pkgs/tools/networking/dnsmasq/default.nix
+++ b/pkgs/tools/networking/dnsmasq/default.nix
@@ -19,6 +19,10 @@ stdenv.mkDerivation rec {
     sha256 = "1yzq6anwgr5rlnwydpszb51cyhp2vjq29b24ck19flbwac1sk73l";
   };
 
+  patches = [
+    ./makefile-defaults.patch
+  ];
+
   postPatch = stdenv.lib.optionalString stdenv.hostPlatform.isLinux ''
     sed '1i#include <linux/sockios.h>' -i src/dhcp.c
   '';
diff --git a/pkgs/tools/networking/dnsmasq/makefile-defaults.patch b/pkgs/tools/networking/dnsmasq/makefile-defaults.patch
new file mode 100644
index 000000000000..ae6b1612f52b
--- /dev/null
+++ b/pkgs/tools/networking/dnsmasq/makefile-defaults.patch
@@ -0,0 +1,55 @@
+diff --git a/Makefile b/Makefile
+index 78e25f0..8e44354 100644
+--- a/Makefile
++++ b/Makefile
+@@ -18,31 +18,31 @@
+ 
+ # Variables you may well want to override.
+ 
+-PREFIX        = /usr/local
+-BINDIR        = $(PREFIX)/sbin
+-MANDIR        = $(PREFIX)/share/man
+-LOCALEDIR     = $(PREFIX)/share/locale
+-BUILDDIR      = $(SRC)
+-DESTDIR       = 
+-CFLAGS        = -Wall -W -O2
+-LDFLAGS       = 
+-COPTS         = 
+-RPM_OPT_FLAGS = 
+-LIBS          = 
++PREFIX        ?= /usr/local
++BINDIR        ?= $(PREFIX)/sbin
++MANDIR        ?= $(PREFIX)/share/man
++LOCALEDIR     ?= $(PREFIX)/share/locale
++BUILDDIR      ?= $(SRC)
++DESTDIR       ?=
++CFLAGS        ?= -Wall -W -O2
++LDFLAGS       ?=
++COPTS         ?=
++RPM_OPT_FLAGS ?=
++LIBS          ?=
+ 
+ #################################################################
+ 
+ # Variables you might want to override.
+ 
+-PKG_CONFIG = pkg-config
+-INSTALL    = install
+-MSGMERGE   = msgmerge
+-MSGFMT     = msgfmt
+-XGETTEXT   = xgettext
++PKG_CONFIG ?= pkg-config
++INSTALL    ?= install
++MSGMERGE   ?= msgmerge
++MSGFMT     ?= msgfmt
++XGETTEXT   ?= xgettext
+ 
+-SRC = src
+-PO  = po
+-MAN = man
++SRC ?= src
++PO  ?= po
++MAN ?= man
+ 
+ #################################################################
+ 
