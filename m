From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/47] deepin.startdde: 5.0.1 -> 5.5.0.13
Date: Tue, 07 Jul 2020 19:36:28 +0000
Message-ID: <92625.patch.011c6af6b9bb@nixpkgs.nixlore.dev>
In-Reply-To: <92625@nixpkgs.nixlore.dev>
References: <92625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92625/commits/011c6af6b9bb11a73eb1f5f2abffca9f1b6c48f1
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/deepin/startdde/default.nix | 38 +++++++++++++----------
 pkgs/desktops/deepin/startdde/deps.nix    | 26 +++++++++++++---
 2 files changed, 44 insertions(+), 20 deletions(-)

diff --git a/pkgs/desktops/deepin/startdde/default.nix b/pkgs/desktops/deepin/startdde/default.nix
index 75b36e85de3c..7ead6772a832 100644
--- a/pkgs/desktops/deepin/startdde/default.nix
+++ b/pkgs/desktops/deepin/startdde/default.nix
@@ -1,7 +1,7 @@
 { stdenv
 , buildGoPackage
 , fetchFromGitHub
-, pkgconfig
+, pkg-config
 , alsaLib
 , coreutils
 , dde-api
@@ -26,10 +26,11 @@
 , kmod
 , libX11
 , libXi
+, libgudev
+, libpulseaudio
 , libcgroup
 , pciutils
 , psmisc
-, pulseaudio
 , systemd
 , xorg
 , wrapGAppsHook
@@ -37,7 +38,7 @@
 
 buildGoPackage rec {
   pname = "startdde";
-  version = "5.0.1";
+  version = "5.5.0.13";
 
   goPackagePath = "pkg.deepin.io/dde/startdde";
 
@@ -45,13 +46,13 @@ buildGoPackage rec {
     owner = "linuxdeepin";
     repo = pname;
     rev = version;
-    sha256 = "1xydmglydksy7hjlavf5pbfy0s0lndgavh8x3kg2mg7d36mbra43";
+    sha256 = "05717npmgzhrylq5v6s5rpnj4n6lyryn15s1kygcmy834qg0j3jz";
   };
 
   goDeps = ./deps.nix;
 
   nativeBuildInputs = [
-    pkgconfig
+    pkg-config
     jq
     wrapGAppsHook
     deepin.setupHook
@@ -79,10 +80,11 @@ buildGoPackage rec {
     kmod
     libX11
     libXi
+    libgudev
+    libpulseaudio
     libcgroup
     pciutils
     psmisc
-    pulseaudio
     systemd
     xorg.xdriinfo
   ];
@@ -93,31 +95,30 @@ buildGoPackage rec {
     # Commented lines below indicates a doubt about how to fix the hard coded path
 
      fixPath $out                    /etc/X11                                  Makefile
+     fixPath $out                    /etc/profile.d                            Makefile
     #fixPath ?                       /etc/xdg/autostop                         autostop/autostop.go
      fixPath ${coreutils}            /bin/ls                                   copyfile_test.go
      fixPath $out                    /usr/share/startdde/auto_launch.json      launch_group.go
-    #fixPath ?                       /usr/bin/kwin_no_scale                    main.go  # not found on deepin linux and archlinux
+     fixPath ${dde-kwin}             /usr/bin/kwin_no_scale                    main.go
      fixPath $out                    /usr/share/startdde/memchecker.json       memchecker/config.go
-     fixPath $out                    /usr/bin/startdde                         misc/00deepin-dde-env
+     fixPath $out                    /usr/bin/startdde                         misc/Xsession.d/00deepin-dde-env
      fixPath ${dde-file-manager}     /usr/bin/dde-file-manager                 misc/auto_launch/chinese.json
      fixPath ${deepin-turbo}         /usr/lib/deepin-turbo/booster-dtkwidget   misc/auto_launch/chinese.json
      fixPath ${dde-daemon}           /usr/lib/deepin-daemon/dde-session-daemon misc/auto_launch/chinese.json misc/auto_launch/default.json
      fixPath ${dde-dock}             /usr/bin/dde-dock                         misc/auto_launch/chinese.json misc/auto_launch/default.json
      fixPath ${dde-file-manager}     /usr/bin/dde-desktop                      misc/auto_launch/chinese.json misc/auto_launch/default.json
-     fixPath $out                    /usr/bin/startdde                         misc/deepin-session
-    #fixPath ?                       /usr/lib/lightdm/config-error-dialog.sh   misc/deepin-session  # provided by lightdm on deepin linux
-    #fixPath ?                       /usr/sbin/lightdm-session                 misc/deepin-session  # provided by lightdm on deepin linux
+     fixPath $out                    /usr/sbin/deepin-fix-xauthority-perm      misc/lightdm.conf
      fixPath ${dde-session-ui}       /usr/bin/dde-lock                         session.go
      fixPath ${dde-session-ui}       /usr/bin/dde-shutdown                     session.go
      fixPath ${dde-session-ui}       /usr/lib/deepin-daemon/dde-osd            session.go
      fixPath ${deepin-desktop-base}  /etc/deepin-version                       session.go
      fixPath ${gnome3.gnome-keyring} /usr/bin/gnome-keyring-daemon             session.go
-     fixPath ${pulseaudio}           /usr/bin/pulseaudio                       sound_effect.go
-    #fixPath ?                       /usr/lib/UIAppSched.hooks                 startmanager.go  # not found anything about this
+    #fixPath ?                       /usr/lib/UIAppSched.hooks                 startmanager.go  # found nothing about this
      fixPath ${dde-session-ui}       /usr/lib/deepin-daemon/dde-welcome        utils.go
      fixPath ${dde-polkit-agent}     /usr/lib/polkit-1-dde/dde-polkit-agent    watchdog/dde_polkit_agent.go
-    #fixPath ?                       /var/log/Xorg.0.log                       wm/driver.go
-    #fixPath ?                       /etc/deepin-wm-switcher/config.json       wm/switcher_config.go  # not present on nixos, deepin linux and archlinux
+
+    substituteInPlace session.go           --replace '"kwin_no_scale"' '"${dde-kwin}/bin/kwin_no_scale"'
+    substituteInPlace watchdog/dde_kwin.go --replace '"kwin_no_scale"' '"${dde-kwin}/bin/kwin_no_scale"'
 
     substituteInPlace wm/driver.go      --replace '/sbin/lsmod'                   "${kmod}/bin/lsmod"
 
@@ -133,13 +134,18 @@ buildGoPackage rec {
   '';
 
   buildPhase = ''
+    GOPATH="$GOPATH:${go-dbus-factory}/share/go"
+    GOPATH="$GOPATH:${go-gir-generator}/share/go"
+    GOPATH="$GOPATH:${go-lib}/share/go"
+    GOPATH="$GOPATH:${dde-api}/share/go"
+
     make -C go/src/${goPackagePath}
   '';
 
   installPhase = ''
     make install PREFIX="$out" -C go/src/${goPackagePath}
     rm -rf $out/share/lightdm  # this is uselesss for NixOS
-    remove-references-to -t ${go} $out/sbin/*
+    remove-references-to -t ${go} $out/bin/* $out/sbin/* $out/lib/deepin-daemon/*
   '';
 
   postFixup = ''
diff --git a/pkgs/desktops/deepin/startdde/deps.nix b/pkgs/desktops/deepin/startdde/deps.nix
index 8898b8c50fb7..5bf087480c83 100644
--- a/pkgs/desktops/deepin/startdde/deps.nix
+++ b/pkgs/desktops/deepin/startdde/deps.nix
@@ -9,13 +9,22 @@
       sha256 = "18nyqv0ic35fs9fny8sj84c00vbxs8mnric6vr6yl42624fh5id6";
     };
   }
+  {
+    goPackagePath = "github.com/davecgh/go-spew";
+    fetch = {
+      type = "git";
+      url = "https://github.com/davecgh/go-spew";
+      rev = "d8f796af33cc11cb798c1aaeb27a4ebc5099927d";
+      sha256 = "19z27f306fpsrjdvkzd61w1bdazcdbczjyjck177g33iklinhpvx";
+    };
+  }
   {
     goPackagePath = "github.com/linuxdeepin/go-x11-client";
     fetch = {
       type = "git";
       url = "https://github.com/linuxdeepin/go-x11-client";
-      rev = "b5b01565d224d5ccd5a4143d9099acceb23e182a";
-      sha256 = "1lnffjp8bqy6f8caw6drg1js6hny5w7432riqchcrcd4q85d94rs";
+      rev = "ace666086b736674685a56d457a1426eecf16782";
+      sha256 = "1mnsgshg9y7c8qsqkhqassxf6j8xd1xp4frh92ihbqmsk7c4v1j2";
     };
   }
   {
@@ -23,8 +32,17 @@
     fetch = {
       type = "git";
       url = "https://go.googlesource.com/net";
-      rev = "daa7c04131f568e31c51927b359a2d197a357058";
-      sha256 = "17gbfvb5iqyayzw0zd6q218zsbf7x74rflvn18wkxvsw95n1y54h";
+      rev = "3edf25e44fccea9e11b919341e952fca722ef460";
+      sha256 = "01iyxw6r5gb5lgdzs5sdkw4p31rjf2b14vvy45gryhjrcbg13r1a";
+    };
+  }
+  {
+    goPackagePath = "golang.org/x/xerrors";
+    fetch = {
+      type = "git";
+      url = "https://go.googlesource.com/xerrors";
+      rev = "5ec99f83aff198f5fbd629d6c8d8eb38a04218ca";
+      sha256 = "1dbzc3gmf2haazpv7cgmv97rq40g2xzwbglc17vas8dwhgwgwrzb";
     };
   }
 ]
