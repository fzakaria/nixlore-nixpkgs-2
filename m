From: "Rahul Butani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] lm4tools: init at 0.1.3
Date: Sat, 28 May 2022 00:46:15 +0000
Message-ID: <175052.patch.8b83688a99e3@nixpkgs.nixlore.dev>
In-Reply-To: <175052@nixpkgs.nixlore.dev>
References: <175052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175052/commits/8b83688a99e36472a4dee952a6c64d1b9a3a4329
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/embedded/lm4tools/default.nix | 60 +++++++++++++++++++
 .../lm4tools/macOS-use-pkg-config.patch       | 31 ++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 93 insertions(+)
 create mode 100644 pkgs/development/embedded/lm4tools/default.nix
 create mode 100644 pkgs/development/embedded/lm4tools/macOS-use-pkg-config.patch

diff --git a/pkgs/development/embedded/lm4tools/default.nix b/pkgs/development/embedded/lm4tools/default.nix
new file mode 100644
index 000000000000..72d313fbc316
--- /dev/null
+++ b/pkgs/development/embedded/lm4tools/default.nix
@@ -0,0 +1,60 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, pkg-config
+, libusb1
+, darwin
+, testers
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lm4tools";
+  version = "0.1.3";
+
+  src = fetchFromGitHub {
+    owner = "utzig";
+    repo = finalAttrs.pname;
+    rev = "v${finalAttrs.version}";
+    sha256 = "ZjuCH/XjQEgg6KHAvb95/BkAy+C2OdbtBb/i6K30+uo=";
+  };
+
+  patches = [
+    # We don't want the Makefile to assume `libusb` lives in
+    # /usr/local/lib.
+    ./macOS-use-pkg-config.patch
+  ];
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ libusb1 ]
+    ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
+      AppKit Carbon IOKit
+    ]);
+
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  # `lmicdiusb` has no help text so we don't check that it can run.
+  doCheck = true;
+  passthru.tests = {
+    lm4flash = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      command = "${finalAttrs.finalPackage.meta.mainProgram} -V";
+    };
+  };
+
+  meta = with lib; rec {
+    description  = "Tools for TI Stellaris boards";
+    longDescription = ''
+      Tools to enable multi-platform development on the TI Stellaris
+      Launchpad boards (lm4f) and TI Tiva C boards (tm4c).
+
+      Includes `lm4flash` and `lmicdiusb`.
+    '';
+    homepage     = "https://github.com/utzig/lm4tools";
+    downloadPage = "${homepage}/releases/tag/v${finalAttrs.version}";
+    changelog    = downloadPage;
+    license      = with licenses; [ gpl2Plus bsd3 ];
+    maintainers  = with lib.maintainers; [ rrbutani ];
+    mainProgram  = "lm4flash";
+    platforms    = with lib.platforms; unix ++ windows;
+  };
+})
diff --git a/pkgs/development/embedded/lm4tools/macOS-use-pkg-config.patch b/pkgs/development/embedded/lm4tools/macOS-use-pkg-config.patch
new file mode 100644
index 000000000000..65071c9efb77
--- /dev/null
+++ b/pkgs/development/embedded/lm4tools/macOS-use-pkg-config.patch
@@ -0,0 +1,31 @@
+diff --git a/lmicdiusb/Makefile b/lmicdiusb/Makefile
+index 8810d45..c5d5689 100644
+--- a/lmicdiusb/Makefile
++++ b/lmicdiusb/Makefile
+@@ -37,9 +37,6 @@
+ #//
+ #//*****************************************************************************
+ ifeq ($(shell uname),Darwin)
+-	LIBUSB_CFLAGS := -I/usr/local/include/libusb-1.0
+-	LIBUSB_LIBDIR := /usr/local/lib
+-	LIBUSB_LIBS := -lusb-1.0
+ 	LDFLAGS += -framework AppKit -framework Carbon -framework IOKit
+ endif
+ 
+@@ -49,11 +46,9 @@ ifeq ($(shell uname),FreeBSD)
+ 	LIBUSB_LIBS := -lusb
+ endif
+ 
+-ifeq ($(shell uname),Linux)
+ 	LIBUSB_CFLAGS ?= $(shell pkg-config --cflags libusb-1.0)
+ 	LIBUSB_LIBDIR ?= $(shell pkg-config --variable=libdir libusb-1.0)
+ 	LIBUSB_LIBS ?= $(shell pkg-config --libs-only-l libusb-1.0)
+-endif
+ 
+ VPATH += $(LIBUSB_LIBDIR)
+ 
+@@ -78,4 +73,3 @@ endif
+ 
+ clean:
+ 	rm -rf lmicdi lmicdi.o socket.o gdb.o
+-
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3464400f0eae..6e031513f6fb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18877,6 +18877,8 @@ with pkgs;
 
   ls-lint = callPackage ../development/tools/ls-lint { };
 
+  lm4tools = callPackage ../development/embedded/lm4tools { };
+
   lsof = callPackage ../development/tools/misc/lsof { };
 
   ltrace = callPackage ../development/tools/misc/ltrace { };
