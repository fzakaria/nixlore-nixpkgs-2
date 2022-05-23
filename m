From: "davidak" <git@davidak.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weston: enable demo-clients
Date: Mon, 23 May 2022 06:28:37 +0000
Message-ID: <174079.patch.ea6de8353d25@nixpkgs.nixlore.dev>
In-Reply-To: <174079@nixpkgs.nixlore.dev>
References: <174079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174079/commits/ea6de8353d2577108252af4979eb2c62f65e8c97
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/weston/default.nix | 4 ++--
 pkgs/top-level/all-packages.nix                      | 1 +
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/window-managers/weston/default.nix b/pkgs/applications/window-managers/weston/default.nix
index 043e2b02a7fb..c37332fdf2fb 100644
--- a/pkgs/applications/window-managers/weston/default.nix
+++ b/pkgs/applications/window-managers/weston/default.nix
@@ -3,7 +3,7 @@
 , libXcursor, xlibsWrapper, udev, libdrm, mtdev, libjpeg, pam, dbus, libinput, libevdev
 , colord, lcms2, pipewire ? null
 , pango ? null, libunwind ? null, freerdp ? null, vaapi ? null, libva ? null
-, libwebp ? null, xwayland ? null, wayland-protocols
+, libwebp ? null, xwayland ? null, demo ? true, wayland-protocols
 # beware of null defaults, as the parameters *are* supplied by callPackage by default
 }:
 
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
     "-Dremoting=false" # TODO
     "-Dpipewire=${boolToString (pipewire != null)}"
     "-Dimage-webp=${boolToString (libwebp != null)}"
-    "-Ddemo-clients=false"
+    "-Ddemo-clients=${boolToString (demo != null)}"
     "-Dsimple-clients="
     "-Dtest-junit-xml=false"
     # TODO:
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e50917ea399a..86daa62a9f02 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30499,6 +30499,7 @@ with pkgs;
     libwebp = null;
     xwayland = null;
     pipewire = null;
+    demo = null;
   };
 
   chatterino2 = libsForQt5.callPackage ../applications/networking/instant-messengers/chatterino2 {};
