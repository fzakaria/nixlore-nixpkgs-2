From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] bsnes-hd: move to bsnes/ subdir
Date: Mon, 18 Apr 2022 01:54:16 +0000
Message-ID: <169147.patch.a6035820148b@nixpkgs.nixlore.dev>
In-Reply-To: <169147@nixpkgs.nixlore.dev>
References: <169147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169147/commits/a6035820148b2e645166422d26596ef6bffcec1a
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/bsnes-hd/default.nix            | 55 -------------------
 .../bsnes-hd/macos-copy-app-to-prefix.patch   | 18 ------
 .../macos-replace-sips-with-png2icns.patch    | 13 -----
 .../emulators/bsnes/bsnes-hd/default.nix      | 55 +++++++++++++++++++
 .../bsnes-hd/macos-copy-app-to-prefix.patch   | 18 ++++++
 .../macos-replace-sips-with-png2icns.patch    | 13 +++++
 pkgs/top-level/all-packages.nix               |  2 +-
 7 files changed, 87 insertions(+), 87 deletions(-)
 delete mode 100644 pkgs/applications/emulators/bsnes-hd/default.nix
 delete mode 100644 pkgs/applications/emulators/bsnes-hd/macos-copy-app-to-prefix.patch
 delete mode 100644 pkgs/applications/emulators/bsnes-hd/macos-replace-sips-with-png2icns.patch
 create mode 100644 pkgs/applications/emulators/bsnes/bsnes-hd/default.nix
 create mode 100644 pkgs/applications/emulators/bsnes/bsnes-hd/macos-copy-app-to-prefix.patch
 create mode 100644 pkgs/applications/emulators/bsnes/bsnes-hd/macos-replace-sips-with-png2icns.patch

diff --git a/pkgs/applications/emulators/bsnes-hd/default.nix b/pkgs/applications/emulators/bsnes-hd/default.nix
deleted file mode 100644
index 6494185958c2..000000000000
--- a/pkgs/applications/emulators/bsnes-hd/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{ lib, stdenv, fetchFromGitHub
-, pkg-config
-, libX11, libXv
-, udev
-, SDL2
-, gtk2, gtksourceview
-, alsa-lib, libao, openal, libpulseaudio
-, libicns, Cocoa, OpenAL
-}:
-
-stdenv.mkDerivation {
-  pname = "bsnes-hd";
-  version = "10.6-beta";
-
-  src = fetchFromGitHub {
-    owner = "DerKoun";
-    repo = "bsnes-hd";
-    rev = "beta_10_6";
-    sha256 = "0f3cd89fd0lqskzj98cc1pzmdbscq0psdjckp86w94rbchx7iw4h";
-  };
-
-  patches = [
-    # Replace invocation of `sips` with an equivalent invocation of `png2icns`
-    # while assembling the .app directory hierarchy in the macos build. The
-    # `sips` executable isn't in our environment during the build, but
-    # `png2icns` is available by way of the dependency on libicns.
-    ./macos-replace-sips-with-png2icns.patch
-
-    # During `make install` on macos the Makefile wants to move the .app into
-    # the current user's home directory. This patches the Makefile such that
-    # the .app ends up in $(prefix)/Applications. The $(prefix) variable will
-    # be set to $out, so this will result in the .app ending up in the
-    # Applications directory in the current nix profile.
-    ./macos-copy-app-to-prefix.patch
-  ];
-
-  nativeBuildInputs = [ pkg-config ]
-    ++ lib.optionals stdenv.isDarwin [ libicns ];
-
-  buildInputs = [ SDL2 libao ]
-    ++ lib.optionals stdenv.isLinux [ libX11 libXv udev gtk2 gtksourceview alsa-lib openal libpulseaudio ]
-    ++ lib.optionals stdenv.isDarwin [ Cocoa OpenAL ];
-
-  enableParallelBuilding = true;
-
-  makeFlags = [ "-C" "bsnes" "prefix=$(out)" ];
-
-  meta = with lib; {
-    description = "A fork of bsnes that adds HD video features";
-    homepage = "https://github.com/DerKoun/bsnes-hd";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ stevebob ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/applications/emulators/bsnes-hd/macos-copy-app-to-prefix.patch b/pkgs/applications/emulators/bsnes-hd/macos-copy-app-to-prefix.patch
deleted file mode 100644
index d38efbc99bce..000000000000
--- a/pkgs/applications/emulators/bsnes-hd/macos-copy-app-to-prefix.patch
+++ /dev/null
@@ -1,18 +0,0 @@
-diff --git a/bsnes/target-bsnes/GNUmakefile b/bsnes/target-bsnes/GNUmakefile
-index 7a3ab9f..ec8a1a4 100644
---- a/bsnes/target-bsnes/GNUmakefile
-+++ b/bsnes/target-bsnes/GNUmakefile
-@@ -43,11 +43,8 @@ ifeq ($(platform),windows)
- else ifeq ($(shell id -un),root)
- 	$(error "make install should not be run as root")
- else ifeq ($(platform),macos)
--	mkdir -p ~/Library/Application\ Support/$(name)/
--	mkdir -p ~/Library/Application\ Support/$(name)/Database/
--	mkdir -p ~/Library/Application\ Support/$(name)/Firmware/
--	mkdir -p ~/Library/Application\ Support/$(name)/Shaders/
--	cp -R out/$(name).app /Applications/$(name).app
-+	mkdir -p $(prefix)/Applications
-+	cp -R out/$(name).app $(prefix)/Applications
- else ifneq ($(filter $(platform),linux bsd),)
- 	mkdir -p $(prefix)/bin/
- 	mkdir -p $(prefix)/share/applications/
diff --git a/pkgs/applications/emulators/bsnes-hd/macos-replace-sips-with-png2icns.patch b/pkgs/applications/emulators/bsnes-hd/macos-replace-sips-with-png2icns.patch
deleted file mode 100644
index 85adb33e3ab4..000000000000
--- a/pkgs/applications/emulators/bsnes-hd/macos-replace-sips-with-png2icns.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/bsnes/target-bsnes/GNUmakefile b/bsnes/target-bsnes/GNUmakefile
-index 4c67bde..7a3ab9f 100644
---- a/bsnes/target-bsnes/GNUmakefile
-+++ b/bsnes/target-bsnes/GNUmakefile
-@@ -33,7 +33,7 @@ ifeq ($(platform),macos)
- 	cp Database/* out/$(name).app/Contents/MacOS/Database/
- 	cp -r ../shaders/* out/$(name).app/Contents/macOS/Shaders/
- 	cp $(ui)/resource/$(name).plist out/$(name).app/Contents/Info.plist
--	sips -s format icns $(ui)/resource/$(name).png --out out/$(name).app/Contents/Resources/$(name).icns
-+	png2icns out/$(name).app/Contents/Resources/$(name).icns $(ui)/resource/$(name).png
- endif
- 
- verbose: hiro.verbose ruby.verbose nall.verbose all;
diff --git a/pkgs/applications/emulators/bsnes/bsnes-hd/default.nix b/pkgs/applications/emulators/bsnes/bsnes-hd/default.nix
new file mode 100644
index 000000000000..6494185958c2
--- /dev/null
+++ b/pkgs/applications/emulators/bsnes/bsnes-hd/default.nix
@@ -0,0 +1,55 @@
+{ lib, stdenv, fetchFromGitHub
+, pkg-config
+, libX11, libXv
+, udev
+, SDL2
+, gtk2, gtksourceview
+, alsa-lib, libao, openal, libpulseaudio
+, libicns, Cocoa, OpenAL
+}:
+
+stdenv.mkDerivation {
+  pname = "bsnes-hd";
+  version = "10.6-beta";
+
+  src = fetchFromGitHub {
+    owner = "DerKoun";
+    repo = "bsnes-hd";
+    rev = "beta_10_6";
+    sha256 = "0f3cd89fd0lqskzj98cc1pzmdbscq0psdjckp86w94rbchx7iw4h";
+  };
+
+  patches = [
+    # Replace invocation of `sips` with an equivalent invocation of `png2icns`
+    # while assembling the .app directory hierarchy in the macos build. The
+    # `sips` executable isn't in our environment during the build, but
+    # `png2icns` is available by way of the dependency on libicns.
+    ./macos-replace-sips-with-png2icns.patch
+
+    # During `make install` on macos the Makefile wants to move the .app into
+    # the current user's home directory. This patches the Makefile such that
+    # the .app ends up in $(prefix)/Applications. The $(prefix) variable will
+    # be set to $out, so this will result in the .app ending up in the
+    # Applications directory in the current nix profile.
+    ./macos-copy-app-to-prefix.patch
+  ];
+
+  nativeBuildInputs = [ pkg-config ]
+    ++ lib.optionals stdenv.isDarwin [ libicns ];
+
+  buildInputs = [ SDL2 libao ]
+    ++ lib.optionals stdenv.isLinux [ libX11 libXv udev gtk2 gtksourceview alsa-lib openal libpulseaudio ]
+    ++ lib.optionals stdenv.isDarwin [ Cocoa OpenAL ];
+
+  enableParallelBuilding = true;
+
+  makeFlags = [ "-C" "bsnes" "prefix=$(out)" ];
+
+  meta = with lib; {
+    description = "A fork of bsnes that adds HD video features";
+    homepage = "https://github.com/DerKoun/bsnes-hd";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ stevebob ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/applications/emulators/bsnes/bsnes-hd/macos-copy-app-to-prefix.patch b/pkgs/applications/emulators/bsnes/bsnes-hd/macos-copy-app-to-prefix.patch
new file mode 100644
index 000000000000..d38efbc99bce
--- /dev/null
+++ b/pkgs/applications/emulators/bsnes/bsnes-hd/macos-copy-app-to-prefix.patch
@@ -0,0 +1,18 @@
+diff --git a/bsnes/target-bsnes/GNUmakefile b/bsnes/target-bsnes/GNUmakefile
+index 7a3ab9f..ec8a1a4 100644
+--- a/bsnes/target-bsnes/GNUmakefile
++++ b/bsnes/target-bsnes/GNUmakefile
+@@ -43,11 +43,8 @@ ifeq ($(platform),windows)
+ else ifeq ($(shell id -un),root)
+ 	$(error "make install should not be run as root")
+ else ifeq ($(platform),macos)
+-	mkdir -p ~/Library/Application\ Support/$(name)/
+-	mkdir -p ~/Library/Application\ Support/$(name)/Database/
+-	mkdir -p ~/Library/Application\ Support/$(name)/Firmware/
+-	mkdir -p ~/Library/Application\ Support/$(name)/Shaders/
+-	cp -R out/$(name).app /Applications/$(name).app
++	mkdir -p $(prefix)/Applications
++	cp -R out/$(name).app $(prefix)/Applications
+ else ifneq ($(filter $(platform),linux bsd),)
+ 	mkdir -p $(prefix)/bin/
+ 	mkdir -p $(prefix)/share/applications/
diff --git a/pkgs/applications/emulators/bsnes/bsnes-hd/macos-replace-sips-with-png2icns.patch b/pkgs/applications/emulators/bsnes/bsnes-hd/macos-replace-sips-with-png2icns.patch
new file mode 100644
index 000000000000..85adb33e3ab4
--- /dev/null
+++ b/pkgs/applications/emulators/bsnes/bsnes-hd/macos-replace-sips-with-png2icns.patch
@@ -0,0 +1,13 @@
+diff --git a/bsnes/target-bsnes/GNUmakefile b/bsnes/target-bsnes/GNUmakefile
+index 4c67bde..7a3ab9f 100644
+--- a/bsnes/target-bsnes/GNUmakefile
++++ b/bsnes/target-bsnes/GNUmakefile
+@@ -33,7 +33,7 @@ ifeq ($(platform),macos)
+ 	cp Database/* out/$(name).app/Contents/MacOS/Database/
+ 	cp -r ../shaders/* out/$(name).app/Contents/macOS/Shaders/
+ 	cp $(ui)/resource/$(name).plist out/$(name).app/Contents/Info.plist
+-	sips -s format icns $(ui)/resource/$(name).png --out out/$(name).app/Contents/Resources/$(name).icns
++	png2icns out/$(name).app/Contents/Resources/$(name).icns $(ui)/resource/$(name).png
+ endif
+ 
+ verbose: hiro.verbose ruby.verbose nall.verbose all;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8197b3aaa491..927e4645e49f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1372,7 +1372,7 @@ with pkgs;
 
   ares = callPackage ../applications/emulators/bsnes/ares { };
 
-  bsnes-hd = callPackage ../applications/emulators/bsnes-hd {
+  bsnes-hd = callPackage ../applications/emulators/bsnes/bsnes-hd {
     inherit (gnome2) gtksourceview;
     inherit (darwin.apple_sdk.frameworks) Cocoa OpenAL;
   };
