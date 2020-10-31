From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadd-notification-center: init at 1.7.2
Date: Sat, 31 Oct 2020 22:02:13 +0000
Message-ID: <89118.c719993824@nixpkgs.nixlore.dev>
In-Reply-To: <89118@nixpkgs.nixlore.dev>
References: <89118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89118#issuecomment-719993824
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested locally on Sway after rebasing on latest master and it worked fine.

Here's the patch for `hicolor-icon-theme`:
``` patch
diff --git a/pkgs/applications/misc/deadd-notification-center/default.nix b/pkgs/applications/misc/deadd-notification-center/default.nix
index 98fe799b110..ed5100d722a 100644
--- a/pkgs/applications/misc/deadd-notification-center/default.nix
+++ b/pkgs/applications/misc/deadd-notification-center/default.nix
@@ -1,9 +1,11 @@
 { stdenv
 , fetchurl
 , autoPatchelfHook
+, wrapGAppsHook
 , gtk3
 , gobject-introspection
 , libxml2
+, hicolor-icon-theme
 }:
 
 let
@@ -25,12 +27,16 @@ stdenv.mkDerivation rec {
 
   dontUnpack = true;
 
-  nativeBuildInputs = [ autoPatchelfHook ];
+  nativeBuildInputs = [
+    autoPatchelfHook
+    wrapGAppsHook
+  ];
 
   buildInputs = [
     gtk3
     gobject-introspection
     libxml2
+    hicolor-icon-theme
   ];
 
   installPhase = ''
@@ -38,7 +44,7 @@ stdenv.mkDerivation rec {
     cp $src $out/bin/deadd-notification-center
     chmod +x $out/bin/deadd-notification-center
 
-    sed "s|##PREFIX##|$out|g" ${dbusService} > $out/share/dbus-1/services/com.ph-uhl.deadd.notification.service 
+    sed "s|##PREFIX##|$out|g" ${dbusService} > $out/share/dbus-1/services/com.ph-uhl.deadd.notification.service
   '';
 
   meta = with stdenv.lib; {

```
Locally tested deadd-notification-center and Spotify with the following commands:
``` console
$ nix-shell --pure -I nixpkgs=<PATH-TO-LOCAL-NIXPKGS> -p deadd-notification-center dbus --run "dbus-run-session -- bash -c 'echo \$DBUS_SESSION_BUS_ADDRESS; deadd-notification-center'" &
unix:abstract=/tmp/dbus-0VyhuZqAYs,guid=long-string

[nix-shell:~]$ DBUS_SESSION_BUS_ADDRESS="<copy-paste result above>" spotify &
```
Note that processes are not killed upon leaving the shell and must be manually killed.

Spotify's icon is still missing (which is expected since there is no icon theme in the pure shell in $XDG_DATA_DIRS) but the warning disappears.
