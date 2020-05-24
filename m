From: "Jordi Masip" <jordi@masip.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/36] requested changes
Date: Sun, 24 May 2020 10:51:51 +0000
Message-ID: <88767.patch.64b4b1e5c5c7@nixpkgs.nixlore.dev>
In-Reply-To: <88767@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767/commits/64b4b1e5c5c7d0a29ba9fba7ab7e9f38a641b63c
X-GitHub-Login: masipcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/feedbackd/default.nix        |  4 ++--
 pkgs/applications/misc/squeekboard/default.nix      | 11 ++++++++---
 pkgs/applications/misc/squeekboard/desktop-in.patch | 11 +++++++++++
 pkgs/applications/window-managers/phosh/default.nix |  4 ++--
 4 files changed, 23 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/applications/misc/squeekboard/desktop-in.patch

diff --git a/pkgs/applications/misc/feedbackd/default.nix b/pkgs/applications/misc/feedbackd/default.nix
index ecd1f1f8df19..fae6c478d93f 100644
--- a/pkgs/applications/misc/feedbackd/default.nix
+++ b/pkgs/applications/misc/feedbackd/default.nix
@@ -30,6 +30,8 @@ stdenv.mkDerivation rec {
     ninja
     pkg-config
     wrapGAppsHook
+    vala
+    gobject-introspection
   ];
 
   buildInputs = [
@@ -37,8 +39,6 @@ stdenv.mkDerivation rec {
     gsound
     libgudev
     json-glib
-    vala
-    gobject-introspection
   ];
 
   meta = with stdenv.lib; {
diff --git a/pkgs/applications/misc/squeekboard/default.nix b/pkgs/applications/misc/squeekboard/default.nix
index b9d0fbf8f506..d327cb990434 100644
--- a/pkgs/applications/misc/squeekboard/default.nix
+++ b/pkgs/applications/misc/squeekboard/default.nix
@@ -12,11 +12,11 @@
 , wayland-protocols
 , rustc
 , cargo
-, libcroco
 , libxml2
 , libxkbcommon
 , rustPlatform
 , makeWrapper
+, substituteAll
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -56,6 +56,7 @@ rustPlatform.buildRustPackage rec {
 
   patches = [
     ./rm-dep-libcroco.patch
+    ./desktop-in.patch
   ];
 
   cargoSha256 = "1fkhj4i2l2hdk9wvld6ryvnm1mxfwx3s555r7n42pg9f5namn1sr";
@@ -71,8 +72,12 @@ rustPlatform.buildRustPackage rec {
   '';
 
   postFixup = ''
-    mkdir -p $out/bin
-    cp _build/src/squeekboard $out/bin/
+    mkdir -p $out/bin $out/share/applications/
+    substituteInPlace "$out/usr/local/share/applications/sm.puri.Squeekboard.desktop" \
+        --replace "@squeekboard@" "$out"
+    cp -r $out/usr/local/share/applications/ $out/share/
+    cp $out/usr/local/bin/squeekboard $out/bin/
+    rm -r $out/usr
   '';
 
   check = false;
diff --git a/pkgs/applications/misc/squeekboard/desktop-in.patch b/pkgs/applications/misc/squeekboard/desktop-in.patch
new file mode 100644
index 000000000000..ff27ea98b268
--- /dev/null
+++ b/pkgs/applications/misc/squeekboard/desktop-in.patch
@@ -0,0 +1,11 @@
+--- a/data/sm.puri.Squeekboard.desktop.in	2020-05-24 20:47:02.034168109 +0200
++++ b/data/sm.puri.Squeekboard.desktop.in	2020-05-24 20:47:36.317506736 +0200
+@@ -2,7 +2,7 @@
+ Name=Squeekboard
+ GenericName=Squeekboard Virtual Keyboard
+ Comment=Virtual Keyboard
+-Exec=squeekboard
++Exec=@squeekboard@/bin/squeekboard
+ Terminal=false
+ Type=Application
+ NoDisplay=true
diff --git a/pkgs/applications/window-managers/phosh/default.nix b/pkgs/applications/window-managers/phosh/default.nix
index 5b80e028a7d2..18352cef243a 100644
--- a/pkgs/applications/window-managers/phosh/default.nix
+++ b/pkgs/applications/window-managers/phosh/default.nix
@@ -35,8 +35,8 @@ let
     domain = "gitlab.gnome.org";
     owner = "GNOME";
     repo = "libgnome-volume-control";
-    rev = "ae1a34aafce7026b8c0f65a43c9192d756fe1057";
-    sha256 = "0a4qh5pgyjki904qf7qmvqz2ksxb0p8xhgl2aixfbhixn0pw6saw";
+    rev = "e2be83ee4a47da9c4c4fbf302a63f04b8d5683b9";
+    sha256 = "00sa48nzv15p2l4brh9ng06bzp1q8sw5v1srkz4s3kc4k42sl9vy";
   };
 
   # The upstream desktop file in phosh repo points to a stub executable
