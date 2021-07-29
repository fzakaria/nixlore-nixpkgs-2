From: "James Andariese" <james@strudelline.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] yabai: 3.3.4 -> 3.3.10
Date: Thu, 29 Jul 2021 02:21:13 +0000
Message-ID: <131911.patch.37e0c4098d82@nixpkgs.nixlore.dev>
In-Reply-To: <131911@nixpkgs.nixlore.dev>
References: <131911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131911/commits/37e0c4098d82852cec5b305fe5bd3ce09fce460a
X-GitHub-Login: jamesandariese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this also changes it from using darwin.apple_sdk to the darwin.xcode.
this wasn't done because it's a better method (it's probably worse?)
but because I was having troubles.  Some of the discussion can be seen

https://matrix.to/#/!lheuhImcToQZYTQTuI:nixos.org/$lqtsgJyP98Gf-ZGjlFL6LYtkuauDoX-ItsO3wDPpzlw?via=matrix.org&via=supersandro.de&via=nerdsin.space
---
 pkgs/os-specific/darwin/yabai/default.nix | 26 ++++++++++------
 pkgs/os-specific/darwin/yabai/xcode.patch | 38 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  3 +-
 3 files changed, 55 insertions(+), 12 deletions(-)
 create mode 100644 pkgs/os-specific/darwin/yabai/xcode.patch

diff --git a/pkgs/os-specific/darwin/yabai/default.nix b/pkgs/os-specific/darwin/yabai/default.nix
index b371e97d06fc..646740736127 100644
--- a/pkgs/os-specific/darwin/yabai/default.nix
+++ b/pkgs/os-specific/darwin/yabai/default.nix
@@ -1,17 +1,23 @@
-{ lib, stdenv, fetchFromGitHub, Carbon, Cocoa, ScriptingBridge, xxd }:
-
+{ lib, stdenv, fetchFromGitHub, xxd, xcode }:
 stdenv.mkDerivation rec {
   pname = "yabai";
-  version = "3.3.4";
+  version = "3.3.10";
 
-  src = fetchFromGitHub {
-    owner = "koekeishiya";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "1pvyjdxgy7yxxz4x87f8an0dlxvxbnmv5kya8hkzw2na453ihvab";
-  };
+  XCODE_APP = xcode;
+
+  src =
+    fetchFromGitHub {
+      owner = "koekeishiya";
+      repo = pname;
+      rev = "v${version}";
+      sha256 = "1gd88s3a05qvvyjhk5wpw1crb7p1gik1gdxn7pv2vq1x7zyvzvph";
+    };
+
+  patches = [
+      ./xcode.patch
+    ];
 
-  buildInputs = [ Carbon Cocoa ScriptingBridge xxd ];
+  buildInputs = [ xxd xcode ];
 
   installPhase = ''
     mkdir -p $out/bin
diff --git a/pkgs/os-specific/darwin/yabai/xcode.patch b/pkgs/os-specific/darwin/yabai/xcode.patch
new file mode 100644
index 000000000000..a477ec704a1e
--- /dev/null
+++ b/pkgs/os-specific/darwin/yabai/xcode.patch
@@ -0,0 +1,38 @@
+diff --git a/makefile b/makefile
+index 8d069c4..44bbb0a 100644
+--- a/makefile
++++ b/makefile
+@@ -1,4 +1,5 @@
+-FRAMEWORK_PATH = -F/System/Library/PrivateFrameworks
++XCODE_APP      = /Applications/Xcode.app
++FRAMEWORK_PATH = -F$(XCODE_APP)/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks -F$(XCODE_APP)/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/PrivateFrameworks -I$(XCODE_APP)/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include -L$(XCODE_APP)/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/lib
+ FRAMEWORK      = -framework Carbon -framework Cocoa -framework CoreServices -framework SkyLight -framework ScriptingBridge
+ BUILD_FLAGS    = -std=c99 -Wall -g -O0 -fvisibility=hidden -mmacosx-version-min=10.13
+ BUILD_PATH     = ./bin
+@@ -11,6 +12,7 @@ OSAX_SRC       = ./src/osax/sa_loader.c ./src/osax/sa_payload.c ./src/osax/sa_ma
+ YABAI_SRC      = ./src/manifest.m $(OSAX_SRC)
+ OSAX_PATH      = ./src/osax
+ BINS           = $(BUILD_PATH)/yabai
++CLANG          = $(XCODE_APP)/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin/clang $(FRAMEWORK_PATH)
+ 
+ .PHONY: all clean install sign archive man
+ 
+@@ -20,9 +22,9 @@ install: BUILD_FLAGS=-std=c99 -Wall -DNDEBUG -O2 -fvisibility=hidden -mmacosx-ve
+ install: clean-build $(BINS)
+ 
+ $(OSAX_SRC): $(OSAX_PATH)/loader.m $(OSAX_PATH)/payload.m $(OSAX_PATH)/mach_bootstrap.c
+-	clang $(OSAX_PATH)/loader.m -shared -O2 -mmacosx-version-min=10.13 -o $(OSAX_PATH)/loader -framework Foundation
+-	clang $(OSAX_PATH)/payload.m -shared -fPIC -O2 -mmacosx-version-min=10.13 -o $(OSAX_PATH)/payload -framework Foundation -framework Carbon
+-	clang $(OSAX_PATH)/mach_bootstrap.c -shared -fPIC -O2 -mmacosx-version-min=10.13 -o $(OSAX_PATH)/mach_bootstrap -framework Carbon -lpthread
++	$(CLANG) $(OSAX_PATH)/loader.m -shared -O2 -mmacosx-version-min=10.13 -o $(OSAX_PATH)/loader -framework Foundation
++	$(CLANG) $(OSAX_PATH)/payload.m -shared -fPIC -O2 -mmacosx-version-min=10.13 -o $(OSAX_PATH)/payload -framework Foundation -framework Carbon
++	$(CLANG) $(OSAX_PATH)/mach_bootstrap.c -shared -fPIC -O2 -mmacosx-version-min=10.13 -o $(OSAX_PATH)/mach_bootstrap -framework Carbon -lpthread
+ 	xxd -i -a $(OSAX_PATH)/loader $(OSAX_PATH)/sa_loader.c
+ 	xxd -i -a $(OSAX_PATH)/payload $(OSAX_PATH)/sa_payload.c
+ 	xxd -i -a $(OSAX_PATH)/mach_bootstrap $(OSAX_PATH)/sa_mach_bootstrap.c
+@@ -56,4 +58,4 @@ clean: clean-build
+ 
+ $(BUILD_PATH)/yabai: $(YABAI_SRC)
+ 	mkdir -p $(BUILD_PATH)
+-	clang $^ $(BUILD_FLAGS) $(FRAMEWORK_PATH) $(FRAMEWORK) -o $@
++	$(CLANG) $^ $(BUILD_FLAGS) $(FRAMEWORK_PATH) $(FRAMEWORK) -o $@
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a4b8dbf0af09..5f1b0841d037 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32188,8 +32188,7 @@ in
   xzoom = callPackage ../tools/X11/xzoom {};
 
   yabai = callPackage ../os-specific/darwin/yabai {
-    inherit (darwin.apple_sdk.frameworks)
-      Carbon Cocoa ScriptingBridge;
+    xcode = darwin.xcode;
   };
 
   yabause = libsForQt5.callPackage ../misc/emulators/yabause {
