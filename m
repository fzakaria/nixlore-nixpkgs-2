From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] enlightenment.enlightenment: update dependence list
Date: Fri, 22 May 2020 11:32:51 +0000
Message-ID: <88603.patch.4e7552c5fdf2@nixpkgs.nixlore.dev>
In-Reply-To: <88603@nixpkgs.nixlore.dev>
References: <88603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88603/commits/4e7552c5fdf206f87e0ac3f4a266ff43ab2b3eed
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some dependences are not needed anymore, and there are new dependences.
---
 pkgs/desktops/enlightenment/enlightenment.nix | 34 +++++--------------
 1 file changed, 8 insertions(+), 26 deletions(-)

diff --git a/pkgs/desktops/enlightenment/enlightenment.nix b/pkgs/desktops/enlightenment/enlightenment.nix
index 5cd5c6e95225..e8033e5fc79e 100644
--- a/pkgs/desktops/enlightenment/enlightenment.nix
+++ b/pkgs/desktops/enlightenment/enlightenment.nix
@@ -5,22 +5,13 @@
 , pkgconfig
 , gettext
 , alsaLib
+, acpid
 , bc
-, bzip2
+, ddcutil
 , efl
-, gdbm
-, libXdmcp
-, libXrandr
-, libcap
-, libffi
-, libpthreadstubs
-, libxcb
-, luajit
-, mesa
 , pam
-, pcre
-, xcbutilkeysyms
 , xkeyboard_config
+, udisks2
 
 , bluetoothSupport ? true, bluez5
 , pulseSupport ? !stdenv.isDarwin, libpulseaudio
@@ -44,25 +35,16 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     alsaLib
+    acpid # for systems with ACPI for lid events, AC/Battery plug in/out etc
     bc # for the Everything module calculator mode
-    bzip2
+    ddcutil # specifically libddcutil.so.2 for backlight control
     efl
-    gdbm
-    libXdmcp
-    libXrandr
-    libffi
-    libpthreadstubs
-    libxcb
-    luajit
-    mesa
     pam
-    pcre
-    xcbutilkeysyms
     xkeyboard_config
+    udisks2 # for removable storage mounting/unmounting
   ]
-  ++ stdenv.lib.optional stdenv.isLinux libcap
-  ++ stdenv.lib.optional bluetoothSupport bluez5
-  ++ stdenv.lib.optional pulseSupport libpulseaudio
+  ++ stdenv.lib.optional bluetoothSupport bluez5 # for bluetooth configuration and control
+  ++ stdenv.lib.optional pulseSupport libpulseaudio # for proper audio device control and redirection
   ;
 
   patches = [
