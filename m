From: "Rahul Butani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] lm4tools: fix static compilation on macOS
Date: Sat, 28 May 2022 00:46:18 +0000
Message-ID: <175052.patch.e7a7b5c27593@nixpkgs.nixlore.dev>
In-Reply-To: <175052@nixpkgs.nixlore.dev>
References: <175052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175052/commits/e7a7b5c27593ac17f3d03f7c7abd10053d21baa5
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/embedded/lm4tools/default.nix | 28 ++++++++++
 .../pkg-config-static-build-support.patch     | 51 +++++++++++++++++++
 .../use-release-config-for-build.patch        | 11 ++++
 3 files changed, 90 insertions(+)
 create mode 100644 pkgs/development/embedded/lm4tools/pkg-config-static-build-support.patch
 create mode 100644 pkgs/development/embedded/lm4tools/use-release-config-for-build.patch

diff --git a/pkgs/development/embedded/lm4tools/default.nix b/pkgs/development/embedded/lm4tools/default.nix
index 96f2f53b1fe6..5df672d97a4a 100644
--- a/pkgs/development/embedded/lm4tools/default.nix
+++ b/pkgs/development/embedded/lm4tools/default.nix
@@ -28,6 +28,13 @@ stdenv.mkDerivation (finalAttrs: {
     # When cross compiling `pkg-config` may have a prefix; we want to get its
     # name/path from `$PKG_CONFIG`.
     ./use-pkg-config-env-var.patch
+    # Build with `-O2`:
+    ./use-release-config-for-build.patch
+    # Have the `Makefile`s pass `pkg-config` the right flags when doing a
+    # static build.
+    #
+    # See the comment on `configurePhase` below.
+    ./pkg-config-static-build-support.patch
   ] ++ lib.optionals stdenv.hostPlatform.isWindows [
     # The minGW toolchain appends a `.exe` if it's not present which confuses
     # `install`.
@@ -36,6 +43,27 @@ stdenv.mkDerivation (finalAttrs: {
     ./disable-lmicdiusb-build.patch
   ];
 
+  # We want to communicate to the `Makefile`s whether or not we are doing a
+  # static build so that it can pass `--static` to `pkg-config` if we are.
+  # If the `Makefile` does not do this, it will not include "private"
+  # dependencies from `libusb1` (some macOS frameworks) and the build will
+  # fail.
+  #
+  # There doesn't seem to be a canonical way to tell if the stdenv is
+  # configured to make static binaries. The `makeStatic` stdenv adapters,
+  # for example, do not set `stdenv.hostPlatform.isStatic` and add different
+  # flags for macOS/Linux/etc.
+  # See: https://github.com/NixOS/nixpkgs/blob/0c4d65b21efd3ae2fcdec54492cbaa6542352eb9/pkgs/stdenv/adapters.nix#L56-L135
+  #
+  # So, we look for the `--enable-static` configure flag as an indicator
+  # that we're linking statically (even though the `makeStaticDarwin` adapter
+  # in isolation does *not* add this configure flag):
+  configurePhase = ''
+    if [[ "$configureFlags" =~ "--enable-static" ]]; then
+      makeFlagsArray+=(STATIC_BUILD=1)
+    fi
+  '';
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ libusb1 ]
     ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
diff --git a/pkgs/development/embedded/lm4tools/pkg-config-static-build-support.patch b/pkgs/development/embedded/lm4tools/pkg-config-static-build-support.patch
new file mode 100644
index 000000000000..5c847da7bd75
--- /dev/null
+++ b/pkgs/development/embedded/lm4tools/pkg-config-static-build-support.patch
@@ -0,0 +1,51 @@
+diff --git a/lm4flash/Makefile b/lm4flash/Makefile
+index 0a85b35..1f6beef 100644
+--- a/lm4flash/Makefile
++++ b/lm4flash/Makefile
+@@ -2,13 +2,16 @@ EXE := lm4flash
+
+ CC ?= gcc
+ PKG_CONFIG ?= pkg-config
++ifdef STATIC_BUILD
++	PKG_CONFIG_FLAGS += --static
++endif
+ CFLAGS += -Wall
+
+ ifeq ($(shell uname),FreeBSD)
+ LDFLAGS += -lusb
+ else
+-CFLAGS += $(shell $(PKG_CONFIG) --cflags libusb-1.0)
+-LDFLAGS += $(shell $(PKG_CONFIG) --libs libusb-1.0)
++CFLAGS += $(shell $(PKG_CONFIG) $(PKG_CONFIG_FLAGS) --cflags libusb-1.0)
++LDFLAGS += $(shell $(PKG_CONFIG) $(PKG_CONFIG_FLAGS) --libs libusb-1.0)
+ endif
+
+ ifeq ($(shell uname),Darwin)
+diff --git a/lmicdiusb/Makefile b/lmicdiusb/Makefile
+index 088973c..4db4ee4 100644
+--- a/lmicdiusb/Makefile
++++ b/lmicdiusb/Makefile
+@@ -37,6 +37,9 @@
+ #//
+ #//*****************************************************************************
+ PKG_CONFIG ?= pkg-config
++ifdef STATIC_BUILD
++	PKG_CONFIG_FLAGS += --static
++endif
+
+ ifeq ($(shell uname),Darwin)
+ 	LDFLAGS += -framework AppKit -framework IOKit -framework Security
+@@ -48,11 +51,11 @@ ifeq ($(shell uname),FreeBSD)
+ 	LIBUSB_LIBS := -lusb
+ endif
+
+-	LIBUSB_CFLAGS ?= $(shell $(PKG_CONFIG) --cflags libusb-1.0)
+-	LIBUSB_LIBDIR ?= $(shell $(PKG_CONFIG) --variable=libdir libusb-1.0)
++	LIBUSB_CFLAGS ?= $(shell $(PKG_CONFIG) $(PKG_CONFIG_FLAGS) --cflags libusb-1.0)
++	LIBUSB_LIBDIR ?= $(shell $(PKG_CONFIG) $(PKG_CONFIG_FLAGS) --variable=libdir libusb-1.0)
+	LIBUSB_LIBS ?= $(shell $(PKG_CONFIG) --libs-only-l libusb-1.0)
+
+ VPATH += $(LIBUSB_LIBDIR)
+
+-LDFLAGS += -L$(LIBUSB_LIBDIR) -g
++LDFLAGS += $(shell $(PKG_CONFIG) $(PKG_CONFIG_FLAGS) --libs libusb-1.0) -g
diff --git a/pkgs/development/embedded/lm4tools/use-release-config-for-build.patch b/pkgs/development/embedded/lm4tools/use-release-config-for-build.patch
new file mode 100644
index 000000000000..9640c7e3f553
--- /dev/null
+++ b/pkgs/development/embedded/lm4tools/use-release-config-for-build.patch
@@ -0,0 +1,11 @@
+diff --git a/lm4flash/Makefile b/lm4flash/Makefile
+index 20bd741..c872783 100644
+--- a/lm4flash/Makefile
++++ b/lm4flash/Makefile
+@@ -12,5 +12,5 @@ endif
+
+-all: $(EXE)
++all: release
+
+ release: CFLAGS += -O2
+ release: $(EXE)
