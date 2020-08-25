From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pinentry-tty: skip build qt5 and gtk2 libraries
Date: Tue, 25 Aug 2020 20:08:39 +0000
Message-ID: <96306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96306
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When building the pinentry-tty package, the qt5 and gtk2 libraries are prebuilding.
How can I skip prebuilding qt5 and gtk2 libraries?

**Temporary solution**
Remove `"gtk2"`, `"qt"` from `enabledFlavors` and change `pinentryMkDerivation = stdenv.mkDerivation;`
```
diff --git a/pkgs/tools/security/pinentry/default.nix b/pkgs/tools/security/pinentry/default.nix
index e6d07888d1d..fc3dbfa2b14 100644
--- a/pkgs/tools/security/pinentry/default.nix
+++ b/pkgs/tools/security/pinentry/default.nix
@@ -2,7 +2,7 @@
 , libgpgerror, libassuan, qtbase, wrapQtAppsHook
 , ncurses, gtk2, gcr
 , libcap ? null, libsecret ? null
-, enabledFlavors ? [ "curses" "tty" "gtk2" "qt" "gnome3" "emacs" ]
+, enabledFlavors ? [ "curses" "tty" "gnome3" "emacs" ]
 }:

 with stdenv.lib;
@@ -10,10 +10,7 @@ with stdenv.lib;
 assert isList enabledFlavors && enabledFlavors != [];

 let
-  pinentryMkDerivation =
-    if (builtins.elem "qt" enabledFlavors)
-      then mkDerivation
-      else stdenv.mkDerivation;
+  pinentryMkDerivation = stdenv.mkDerivation;

   mkFlag = pfxTrue: pfxFalse: cond: name:
     "--${if cond then pfxTrue else pfxFalse}-${name}";
@@ -31,9 +28,7 @@ let
   flavorInfo = {
     curses = { bin = "curses"; flag = "curses"; buildInputs = [ ncurses ]; };
     tty = { bin = "tty"; flag = "tty"; };
-    gtk2 = { bin = "gtk-2"; flag = "gtk2"; buildInputs = [ gtk2 ]; };
     gnome3 = { bin = "gnome3"; flag = "gnome3"; buildInputs = [ gcr ]; nativeBuildInputs = [ wrapGAppsHook ]; };
-    qt = { bin = "qt"; flag = "qt"; buildInputs = [ qtbase ]; nativeBuildInputs = [ wrapQtAppsHook ]; };
     emacs = { bin = "emacs"; flag = "emacs"; buildInputs = []; };
   };
```

cc @matthewbauer @worldofpeace @flokli @fpletz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96306
