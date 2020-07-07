From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/47] deepin.dde-api: 5.0.0 -> 5.3.0.4
Date: Tue, 07 Jul 2020 19:36:30 +0000
Message-ID: <92625.patch.8c2800e5f6ce@nixpkgs.nixlore.dev>
In-Reply-To: <92625@nixpkgs.nixlore.dev>
References: <92625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92625/commits/8c2800e5f6cee73dbe9ba6e28d2442d2eb2d3aa3
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/deepin/dde-api/default.nix | 46 ++++++++++++-----
 pkgs/desktops/deepin/dde-api/deps.nix    | 65 ++++++++++++++++++++----
 2 files changed, 87 insertions(+), 24 deletions(-)

diff --git a/pkgs/desktops/deepin/dde-api/default.nix b/pkgs/desktops/deepin/dde-api/default.nix
index 95e38a86416c..56d954507642 100644
--- a/pkgs/desktops/deepin/dde-api/default.nix
+++ b/pkgs/desktops/deepin/dde-api/default.nix
@@ -1,14 +1,16 @@
 { stdenv
 , buildGoPackage
 , fetchFromGitHub
-, pkgconfig
+, pkg-config
 , alsaLib
 , bc
 , blur-effect
 , coreutils
+, dbus
 , deepin
 , deepin-gettext-tools
 , fontconfig
+, gdk-pixbuf-xlib
 , go
 , go-dbus-factory
 , go-gir-generator
@@ -26,7 +28,7 @@
 
 buildGoPackage rec {
   pname = "dde-api";
-  version = "5.0.0";
+  version = "5.3.0.4";
 
   goPackagePath = "pkg.deepin.io/dde/api";
 
@@ -34,20 +36,22 @@ buildGoPackage rec {
     owner = "linuxdeepin";
     repo = pname;
     rev = version;
-    sha256 = "0iv4krj6dqdknwvmax7aj40k1h96259kqcfnljadrwpl7cvsvp5p";
+    sha256 = "1fh2g4alskd8h80d19r7h9hi26dz8cl7hmy2l75x95ni22z180zf";
   };
 
   goDeps = ./deps.nix;
 
   nativeBuildInputs = [
-    pkgconfig
+    pkg-config
+    go-dbus-factory
+    go-gir-generator
+    go-lib
     deepin-gettext-tools # build
     deepin.setupHook
 
     # TODO: using $PATH to find run time executable does not work with cross compiling
     bc          # run (to adjust grub theme?)
     blur-effect # run (is it really needed?)
-    coreutils   # run (is it really needed?)
     fontconfig  # run (is it really needed?)
     rfkill      # run
     xcur2png    # run
@@ -55,12 +59,11 @@ buildGoPackage rec {
   ];
 
   buildInputs = [
-    go-dbus-factory      # needed
-    go-gir-generator     # needed
-    go-lib               # build
-
     alsaLib     # needed
+    coreutils
+    dbus
     #glib        # ? arch
+    gdk-pixbuf-xlib  # needed
     gtk3        # build run
     libcanberra # build run
     libgudev    # needed
@@ -85,8 +88,19 @@ buildGoPackage rec {
       misc/systemd/system/deepin-shutdown-sound.service \
       theme_thumb/gtk/gtk.go \
       thumbnails/gtk/gtk.go
-    fixPath $out /boot/grub Makefile     # TODO: confirm where to install grub themes
-    fixPath $out /var Makefile
+
+    fixPath $out /usr/share/dde-api \
+      adjust-grub-theme/main.go \
+      language_support/lang_support.go \
+      lunar-calendar/huangli.go
+
+    fixPath $out /boot/grub adjust-grub-theme/main.go  # TODO: confirm where to install grub themes
+
+    fixPath ${dbus} /usr/bin/dbus-send misc/systemd/system/deepin-login-sound.service
+    fixPath ${coreutils} /usr/bin/true misc/systemd/system/deepin-shutdown-sound.service
+
+    # TODO: consider XDG_DATA_DIRS and XDG_DATA_HOME
+    substituteInPlace themes/theme.go --replace /usr/share /run/current-system/sw/share
 
     # This package wants to install polkit local authority files into
     # /var/lib. Nix does not allow a package to install files into /var/lib
@@ -96,12 +110,17 @@ buildGoPackage rec {
     # /var/lib/polkit-1 (with /etc having priority over /var/lib). An
     # work around is to install them to $out/etc and simlnk them to
     # /etc in the deepin module.
-
-    sed -i -e "s,/var/lib/polkit-1,/etc/polkit-1," Makefile
+    #
+    sed -i -e "s,/var/lib/polkit-1,$out/etc/polkit-1," Makefile
   '';
 
   buildPhase = ''
+    export GOPATH="$GOPATH:${go-dbus-factory}/share/go"
+    export GOPATH="$GOPATH:${go-lib}/share/go"
+    export GOPATH="$GOPATH:${go-gir-generator}/share/go"
+
     export GOCACHE="$TMPDIR/go-cache";
+
     make -C go/src/${goPackagePath}
   '';
 
@@ -123,6 +142,5 @@ buildGoPackage rec {
     license = licenses.gpl3;
     platforms = platforms.linux;
     maintainers = with maintainers; [ romildo ];
-    broken = true; # 2020-08-22 https://hydra.nixos.org/build/125354866/nixlog/2
   };
 }
diff --git a/pkgs/desktops/deepin/dde-api/deps.nix b/pkgs/desktops/deepin/dde-api/deps.nix
index 5ebe1f6af952..587db3a682bb 100644
--- a/pkgs/desktops/deepin/dde-api/deps.nix
+++ b/pkgs/desktops/deepin/dde-api/deps.nix
@@ -32,8 +32,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/disintegration/imaging";
-      rev = "9aab30e6aa535fe3337b489b76759ef97dfaf362";
-      sha256 = "015amm3x989hl3r4gxnixj602fl9j8z53n0lrq804cbfbk7a31fw";
+      rev = "339f5d48a4f3352fe8bcdefe81de01e25f711b09";
+      sha256 = "0hv0bf37ljinn880bn5kbvlgsghjdvnzk913q8h63lzi2pydvhl2";
     };
   }
   {
@@ -41,8 +41,17 @@
     fetch = {
       type = "git";
       url = "https://github.com/fogleman/gg";
-      rev = "4dc34561c649343936bb2d29e23959bd6d98ab12";
-      sha256 = "1x1finzdrr80dd3r7wvf7zb184yjf4dawz7s581p2dr64dcialww";
+      rev = "ad4d1eafac46916fde6a6b375f7389e555f7e040";
+      sha256 = "16shysv6j3qfm4aryk29m5vcwd250h1cf72f4a6pgw606j3fi0zs";
+    };
+  }
+  {
+    goPackagePath = "github.com/godbus/dbus";
+    fetch = {
+      type = "git";
+      url = "https://github.com/godbus/dbus";
+      rev = "efee8394fa9a426004eb24eed1dee80f5efd90af";
+      sha256 = "1wjbkfibf6syahfjgs0g0qrbds3k2gky77chfcw2615sq3aik90d";
     };
   }
   {
@@ -54,13 +63,31 @@
       sha256 = "194w3djc6fv1rgcjqds085b9fq074panc5vw582bcb8dbfzsrqxc";
     };
   }
+  {
+    goPackagePath = "github.com/gosexy/gettext";
+    fetch = {
+      type = "git";
+      url = "https://github.com/gosexy/gettext";
+      rev = "74466a0a0c4a62fea38f44aa161d4bbfbe79dd6b";
+      sha256 = "0asphx8nd7zmp88wk6aakk5292np7yw73akvfdvlvs9q5r5ahkgi";
+    };
+  }
   {
     goPackagePath = "github.com/linuxdeepin/go-x11-client";
     fetch = {
       type = "git";
       url = "https://github.com/linuxdeepin/go-x11-client";
-      rev = "b5b01565d224d5ccd5a4143d9099acceb23e182a";
-      sha256 = "1lnffjp8bqy6f8caw6drg1js6hny5w7432riqchcrcd4q85d94rs";
+      rev = "2874f2925c6becbced5cd9907cdcea11995a5689";
+      sha256 = "1m2ddigbmfi6wrwgkzl62dqrpp9iz1pawbww47cljiyp0gn4m73k";
+    };
+  }
+  {
+    goPackagePath = "github.com/mattn/go-sqlite3";
+    fetch = {
+      type = "git";
+      url = "https://github.com/mattn/go-sqlite3";
+      rev = "2329c6ea75848eeef874a9823d87f406047b64fe";
+      sha256 = "1nma9dfyp8hljh9ip9iz0d5a6syhb55aqdg252w0wy9shkdbani8";
     };
   }
   {
@@ -72,13 +99,31 @@
       sha256 = "005cpiwq28krbjf0zjwpfh63rp4s4is58700idn24fs3g7wdbwya";
     };
   }
+  {
+    goPackagePath = "github.com/rickb777/date";
+    fetch = {
+      type = "git";
+      url = "https://github.com/rickb777/date";
+      rev = "91ffaa5317ed63daf80bc6a7be42187ba1fee8b6";
+      sha256 = "1m3ipmiz6hjv9qppmzgxjcrg5dvz6n647sl7kzji61278r7a1yzb";
+    };
+  }
+  {
+    goPackagePath = "github.com/rickb777/plural";
+    fetch = {
+      type = "git";
+      url = "https://github.com/rickb777/plural";
+      rev = "44251da1de76daab9ce0d4f0d2652e170daa5558";
+      sha256 = "1phkmwfqx1dyqzyi8gxczlb6rkk2h85crvmkrxh5cl268hma9wir";
+    };
+  }
   {
     goPackagePath = "golang.org/x/image";
     fetch = {
       type = "git";
       url = "https://go.googlesource.com/image";
-      rev = "e7c1f5e7dbb87d8921928a6d9fc52fb31ce73b24";
-      sha256 = "0czp897aicqw1dgybj0hc2zzwb20rhqkdqm7siqci3yk7yk9cymf";
+      rev = "972c09e46d762a13c1a3c48b1fa9b87e2c537805";
+      sha256 = "0r42mzrsgdhr64pv7zxnniaj8alpdraphcrp0l6qbs60l6gahjph";
     };
   }
   {
@@ -86,8 +131,8 @@
     fetch = {
       type = "git";
       url = "https://go.googlesource.com/net";
-      rev = "daa7c04131f568e31c51927b359a2d197a357058";
-      sha256 = "17gbfvb5iqyayzw0zd6q218zsbf7x74rflvn18wkxvsw95n1y54h";
+      rev = "3edf25e44fccea9e11b919341e952fca722ef460";
+      sha256 = "01iyxw6r5gb5lgdzs5sdkw4p31rjf2b14vvy45gryhjrcbg13r1a";
     };
   }
   {
