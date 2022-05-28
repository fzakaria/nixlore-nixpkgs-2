From: "Rahul Butani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] lm4tools: fixes for cross-compilation and windows
Date: Sat, 28 May 2022 00:46:17 +0000
Message-ID: <175052.patch.226128185ebe@nixpkgs.nixlore.dev>
In-Reply-To: <175052@nixpkgs.nixlore.dev>
References: <175052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175052/commits/226128185ebed186bfb58d2d174022e1e648ff0b
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/embedded/lm4tools/default.nix | 16 ++++++-
 .../lm4tools/disable-lmicdiusb-build.patch    | 12 +++++
 .../lm4tools/use-pkg-config-env-var.patch     | 47 +++++++++++++++++++
 .../embedded/lm4tools/windows-file-ext.patch  | 19 ++++++++
 4 files changed, 92 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/embedded/lm4tools/disable-lmicdiusb-build.patch
 create mode 100644 pkgs/development/embedded/lm4tools/use-pkg-config-env-var.patch
 create mode 100644 pkgs/development/embedded/lm4tools/windows-file-ext.patch

diff --git a/pkgs/development/embedded/lm4tools/default.nix b/pkgs/development/embedded/lm4tools/default.nix
index 72d313fbc316..96f2f53b1fe6 100644
--- a/pkgs/development/embedded/lm4tools/default.nix
+++ b/pkgs/development/embedded/lm4tools/default.nix
@@ -5,6 +5,10 @@
 , libusb1
 , darwin
 , testers
+# As per the README, `lmicdiusb` is not supported on Windows since it needs
+# `poll`:
+# https://github.com/utzig/lm4tools/blob/61a7d17b85e9b4b040fdaf84e02599d186f8b585/README.md#L15
+, buildLmicdiusb ? !stdenv.hostPlatform.isWindows
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -19,9 +23,17 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   patches = [
-    # We don't want the Makefile to assume `libusb` lives in
-    # /usr/local/lib.
+    # We don't want the Makefile to assume `libusb` lives in /usr/local/lib.
     ./macOS-use-pkg-config.patch
+    # When cross compiling `pkg-config` may have a prefix; we want to get its
+    # name/path from `$PKG_CONFIG`.
+    ./use-pkg-config-env-var.patch
+  ] ++ lib.optionals stdenv.hostPlatform.isWindows [
+    # The minGW toolchain appends a `.exe` if it's not present which confuses
+    # `install`.
+    ./windows-file-ext.patch
+  ] ++ lib.optionals (!buildLmicdiusb) [
+    ./disable-lmicdiusb-build.patch
   ];
 
   nativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/development/embedded/lm4tools/disable-lmicdiusb-build.patch b/pkgs/development/embedded/lm4tools/disable-lmicdiusb-build.patch
new file mode 100644
index 000000000000..ce7f6f2f12d8
--- /dev/null
+++ b/pkgs/development/embedded/lm4tools/disable-lmicdiusb-build.patch
@@ -0,0 +1,12 @@
+diff --git a/Makefile b/Makefile
+index 25544fe..52c4c24 100644
+--- a/Makefile
++++ b/Makefile
+@@ -1,7 +1,5 @@
+ all:
+-	@${MAKE} -C lmicdiusb all
+ 	@${MAKE} -C lm4flash all
+ 
+ install: all
+-	@${MAKE} -C lmicdiusb install
+ 	@${MAKE} -C lm4flash install
diff --git a/pkgs/development/embedded/lm4tools/use-pkg-config-env-var.patch b/pkgs/development/embedded/lm4tools/use-pkg-config-env-var.patch
new file mode 100644
index 000000000000..66b42ce44139
--- /dev/null
+++ b/pkgs/development/embedded/lm4tools/use-pkg-config-env-var.patch
@@ -0,0 +1,47 @@
+diff --git a/lm4flash/Makefile b/lm4flash/Makefile
+index 20bd741..6822d6b 100644
+--- a/lm4flash/Makefile
++++ b/lm4flash/Makefile
+@@ -1,13 +1,14 @@
+ EXE := lm4flash
+ 
+ CC ?= gcc
++PKG_CONFIG ?= pkg-config
+ CFLAGS += -Wall
+ 
+ ifeq ($(shell uname),FreeBSD)
+ LDFLAGS += -lusb
+ else
+-CFLAGS += $(shell pkg-config --cflags libusb-1.0)
+-LDFLAGS += $(shell pkg-config --libs libusb-1.0)
++CFLAGS += $(shell $(PKG_CONFIG) --cflags libusb-1.0)
++LDFLAGS += $(shell $(PKG_CONFIG) --libs libusb-1.0)
+ endif
+ 
+ all: $(EXE)
+diff --git a/lmicdiusb/Makefile b/lmicdiusb/Makefile
+index c5d5689..11cdb89 100644
+--- a/lmicdiusb/Makefile
++++ b/lmicdiusb/Makefile
+@@ -36,6 +36,8 @@
+ #// OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE
+ #//
+ #//*****************************************************************************
++PKG_CONFIG ?= pkg-config
++
+ ifeq ($(shell uname),Darwin)
+ 	LDFLAGS += -framework AppKit -framework Carbon -framework IOKit
+ endif
+@@ -46,9 +48,9 @@ ifeq ($(shell uname),FreeBSD)
+ 	LIBUSB_LIBS := -lusb
+ endif
+ 
+-	LIBUSB_CFLAGS ?= $(shell pkg-config --cflags libusb-1.0)
+-	LIBUSB_LIBDIR ?= $(shell pkg-config --variable=libdir libusb-1.0)
+-	LIBUSB_LIBS ?= $(shell pkg-config --libs-only-l libusb-1.0)
++	LIBUSB_CFLAGS ?= $(shell $(PKG_CONFIG) --cflags libusb-1.0)
++	LIBUSB_LIBDIR ?= $(shell $(PKG_CONFIG) --variable=libdir libusb-1.0)
++	LIBUSB_LIBS ?= $(shell $(PKG_CONFIG) --libs-only-l libusb-1.0)
+ 
+ VPATH += $(LIBUSB_LIBDIR)
+ 
diff --git a/pkgs/development/embedded/lm4tools/windows-file-ext.patch b/pkgs/development/embedded/lm4tools/windows-file-ext.patch
new file mode 100644
index 000000000000..fbc9f2e739cc
--- /dev/null
+++ b/pkgs/development/embedded/lm4tools/windows-file-ext.patch
@@ -0,0 +1,19 @@
+diff --git a/lm4flash/Makefile b/lm4flash/Makefile
+index 20bd741..df1beea 100644
+--- a/lm4flash/Makefile
++++ b/lm4flash/Makefile
+@@ -1,4 +1,4 @@
+-EXE := lm4flash
++EXE := lm4flash.exe
+ 
+ CC ?= gcc
+ CFLAGS += -Wall
+@@ -18,7 +18,7 @@ release: $(EXE)
+ debug: CFLAGS += -g -DDEBUG
+ debug: $(EXE)
+ 
+-$(EXE): $(EXE).c
++$(EXE): lm4flash.c
+ 	$(CC) $(CFLAGS) $^ $(LDFLAGS) -o $@
+ 
+ install: $(EXE)
