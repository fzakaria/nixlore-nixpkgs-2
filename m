From: "Jordi Masip" <jordi@masip.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/36] squeekboard: requested changes
Date: Sun, 24 May 2020 10:51:52 +0000
Message-ID: <88767.patch.f6f20f845eed@nixpkgs.nixlore.dev>
In-Reply-To: <88767@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767/commits/f6f20f845eed536cf93e2581680179beb852eebd
X-GitHub-Login: masipcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/misc/squeekboard/default.nix | 31 +++++++++----------
 .../misc/squeekboard/desktop-in.patch         |  2 +-
 .../misc/squeekboard/rm-dep-libcroco.patch    | 10 ------
 3 files changed, 16 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/applications/misc/squeekboard/rm-dep-libcroco.patch

diff --git a/pkgs/applications/misc/squeekboard/default.nix b/pkgs/applications/misc/squeekboard/default.nix
index d327cb990434..b05a2dbd6d75 100644
--- a/pkgs/applications/misc/squeekboard/default.nix
+++ b/pkgs/applications/misc/squeekboard/default.nix
@@ -4,7 +4,7 @@
 , cmake
 , meson
 , ninja
-, pkgconfig
+, pkg-config
 , gnome3
 , glib
 , gtk3
@@ -17,6 +17,7 @@
 , rustPlatform
 , makeWrapper
 , substituteAll
+, fetchpatch
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -34,7 +35,7 @@ rustPlatform.buildRustPackage rec {
   nativeBuildInputs = [
     meson
     ninja
-    pkgconfig
+    pkg-config
     rustc
     cargo
     glib.dev
@@ -55,29 +56,27 @@ rustPlatform.buildRustPackage rec {
   ];
 
   patches = [
-    ./rm-dep-libcroco.patch
     ./desktop-in.patch
+    # This patch removes the unused dependency 'libcroco' the from meson.build
+    ( fetchpatch {
+      url = "https://source.puri.sm/Librem5/squeekboard/commit/f473a47eb8f394ab6f36704850e7e2bfa74ce8a1.patch";
+      sha256 = "0mlp8c38s4mbza8czf4kdg86kvqw294nbpqfk9apbl92nq0a26zr";
+    })
   ];
 
   cargoSha256 = "1fkhj4i2l2hdk9wvld6ryvnm1mxfwx3s555r7n42pg9f5namn1sr";
 
   NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
 
-  configurePhase = "meson . _build/";
-  buildPhase = ''
-    ninja -C _build test
-  '';
-  installPhase = ''
-    runHook preInstall && DESTDIR="$out" ninja -C _build install && runHook postInstall
-  '';
+  # Don't use buildRustPackage phases, only use it for rust deps setup
+  configurePhase = null;
+  buildPhase = null;
+  checkPhase = null;
+  installPhase = null;
 
   postFixup = ''
-    mkdir -p $out/bin $out/share/applications/
-    substituteInPlace "$out/usr/local/share/applications/sm.puri.Squeekboard.desktop" \
-        --replace "@squeekboard@" "$out"
-    cp -r $out/usr/local/share/applications/ $out/share/
-    cp $out/usr/local/bin/squeekboard $out/bin/
-    rm -r $out/usr
+    substituteInPlace "$out/share/applications/sm.puri.Squeekboard.desktop" \
+        --replace "@bindir@" "$out/bin"
   '';
 
   check = false;
diff --git a/pkgs/applications/misc/squeekboard/desktop-in.patch b/pkgs/applications/misc/squeekboard/desktop-in.patch
index ff27ea98b268..6b41755b8b61 100644
--- a/pkgs/applications/misc/squeekboard/desktop-in.patch
+++ b/pkgs/applications/misc/squeekboard/desktop-in.patch
@@ -5,7 +5,7 @@
  GenericName=Squeekboard Virtual Keyboard
  Comment=Virtual Keyboard
 -Exec=squeekboard
-+Exec=@squeekboard@/bin/squeekboard
++Exec=@bindir@/squeekboard
  Terminal=false
  Type=Application
  NoDisplay=true
diff --git a/pkgs/applications/misc/squeekboard/rm-dep-libcroco.patch b/pkgs/applications/misc/squeekboard/rm-dep-libcroco.patch
deleted file mode 100644
index 988c760cd243..000000000000
--- a/pkgs/applications/misc/squeekboard/rm-dep-libcroco.patch
+++ /dev/null
@@ -1,10 +0,0 @@
---- a/src/meson.build	2020-05-24 15:53:24.899954937 +0200
-+++ b/src/meson.build"	2020-05-24 15:54:25.666123150 +0200
-@@ -38,7 +38,6 @@
-   dependency('gio-2.0', version: '>=2.26.0'),
-   dependency('gnome-desktop-3.0', version: '>=3.0'),
-   dependency('gtk+-3.0', version: '>=3.0'),
--  dependency('libcroco-0.6'),
-   dependency('wayland-client', version: '>=1.14'),
-   dependency('xkbcommon'),
-   cc.find_library('m'),
