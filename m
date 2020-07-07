From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/47] deepin.dde-daemon: 5.0.0 -> 5.11.0.33
Date: Tue, 07 Jul 2020 19:36:16 +0000
Message-ID: <92625.patch.3017a536ae1c@nixpkgs.nixlore.dev>
In-Reply-To: <92625@nixpkgs.nixlore.dev>
References: <92625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92625/commits/3017a536ae1c7218769e6626ede84c85b986b594
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/deepin/dde-daemon/default.nix |  56 ++++++---
 pkgs/desktops/deepin/dde-daemon/deps.nix    | 119 ++++++++++++++++++--
 2 files changed, 152 insertions(+), 23 deletions(-)

diff --git a/pkgs/desktops/deepin/dde-daemon/default.nix b/pkgs/desktops/deepin/dde-daemon/default.nix
index 586b0235ad1a..a1ac9a12db08 100644
--- a/pkgs/desktops/deepin/dde-daemon/default.nix
+++ b/pkgs/desktops/deepin/dde-daemon/default.nix
@@ -3,12 +3,15 @@
 , fetchFromGitHub
 , fetchpatch
 , alsaLib
+, dbus
+, ddcutil
 , dde-api
 , deepin
 , deepin-desktop-base
 , deepin-desktop-schemas
 , deepin-gettext-tools
 , deepin-wallpapers
+, gdk-pixbuf-xlib
 , gettext
 , glib
 , glibc
@@ -16,6 +19,7 @@
 , go-dbus-factory
 , go-gir-generator
 , go-lib
+, gobject-introspection
 , gtk3
 , hicolor-icon-theme
 , libgudev
@@ -23,11 +27,12 @@
 , libnl
 , librsvg
 , linux-pam
+, lshw
 , makeWrapper
 , networkmanager
 , pkg-config
 , pulseaudio
-, python3
+, python3Packages
 , tzdata
 , wrapGAppsHook
 , xkeyboard_config
@@ -35,7 +40,7 @@
 
 buildGoPackage rec {
   pname = "dde-daemon";
-  version = "5.0.0";
+  version = "5.11.0.33";
 
   goPackagePath = "pkg.deepin.io/dde/daemon";
 
@@ -43,14 +48,15 @@ buildGoPackage rec {
     owner = "linuxdeepin";
     repo = pname;
     rev = version;
-    sha256 = "08jri31bvzbaxaq78rpp46ndv0li2dij63hakvd9b9gs786srql1";
+    sha256 = "0n4gmslyi3sfwa79h3zxlnnwmn84cnmjx8w9j0rvysir45fv3g76";
   };
 
   patches = [
     # https://github.com/linuxdeepin/dde-daemon/issues/51
     (fetchpatch {
-      url = "https://github.com/jouyouyun/tap-gesture-patches/raw/master/patches/dde-daemon_3.8.0.patch";
-      sha256 = "1ampdsp9zlg263flswdw9gj10n7gxh7zi6w6z9jgh29xlai05pvh";
+      name = "dde-daemon_5.9.4.2.diff";
+      url = "https://git.archlinux.org/svntogit/community.git/plain/trunk/dde-daemon_5.9.4.2.diff?h=packages/deepin-daemon";
+      sha256 = "1ld2mb6nxwh4f41fdvlfa6pdb9sg8zcw9z4m03iqp6lrxg152gjg";
     })
   ];
 
@@ -60,20 +66,25 @@ buildGoPackage rec {
     deepin-gettext-tools
     deepin.setupHook
     gettext
+    gobject-introspection
     makeWrapper
     networkmanager
     networkmanager.dev
     pkg-config
-    python3
+    python3Packages.pygobject3
+    python3Packages.python
     wrapGAppsHook
   ];
 
   buildInputs = [
     alsaLib
+    dbus
+    ddcutil
     dde-api
     deepin-desktop-base
     deepin-desktop-schemas
     deepin-wallpapers
+    gdk-pixbuf-xlib
     glib
     go-dbus-factory
     go-gir-generator
@@ -85,6 +96,7 @@ buildGoPackage rec {
     libnl
     librsvg
     linux-pam
+    lshw
     pulseaudio
     tzdata
     xkeyboard_config
@@ -92,17 +104,28 @@ buildGoPackage rec {
 
   postPatch = ''
     searchHardCodedPaths  # debugging
+
     patchShebangs network/nm_generator/gen_nm_consts.py
 
     fixPath $out /usr/share/dde/data launcher/manager.go dock/dock_manager_init.go
     fixPath $out /usr/share/dde-daemon launcher/manager.go gesture/config.go
     fixPath ${networkmanager.dev} /usr/share/gir-1.0/NM-1.0.gir network/nm_generator/Makefile
     fixPath ${glibc.bin} /usr/bin/getconf systeminfo/utils.go
-    fixPath ${deepin-desktop-base} /etc/deepin-version systeminfo/version.go accounts/deepinversion.go
+    fixPath ${deepin-desktop-base} /etc/deepin-version systeminfo/version.go
+    fixPath ${deepin-desktop-base} /etc/deepin-version accounts/deepinversion.go
     fixPath ${tzdata} /usr/share/zoneinfo timedate/zoneinfo/zone.go
     fixPath ${dde-api} /usr/lib/deepin-api grub2/modify_manger.go accounts/image_blur.go
     fixPath ${deepin-wallpapers} /usr/share/wallpapers appearance/background/list.go accounts/user.go
     fixPath ${xkeyboard_config} /usr/share/X11/xkb inputdevices/layout_list.go
+    fixPath ${dbus} /usr/bin/dbus-send misc/udev-rules/80-deepin-fprintd.rules
+
+    substituteInPlace system/systeminfo/manager.go --replace \"lshw\" \"${lshw}/bin/lshw\"
+
+    # TODO: kwin_no_scale is provided by dde-kwin, but adding it as a
+    # dependence causes mutual recursion. For now assumes it can be
+    # founded in $PATH:
+
+    substituteInPlace keybinding/utils.go --replace /usr/bin/kwin_no_scale kwin_no_scale
 
     # TODO: deepin-system-monitor comes from dde-extra
 
@@ -125,22 +148,29 @@ buildGoPackage rec {
   '';
 
   buildPhase = ''
-    export PAM_MODULE_DIR="$out/lib/security"
-    # compilation of the nm module is failing
-    #make -C go/src/${goPackagePath}/network/nm_generator gen-nm-code
+    GOPATH="$GOPATH:${go-dbus-factory}/share/go"
+    GOPATH="$GOPATH:${go-gir-generator}/share/go"
+    GOPATH="$GOPATH:${go-lib}/share/go"
+    GOPATH="$GOPATH:${dde-api}/share/go"
+
+    make gen-nm-code \
+      PYTHONPATH=${python3Packages.pygobject3}/${python3Packages.python.sitePackages}:$PYTHONPATH \
+      -C go/src/${goPackagePath}/network/nm_generator
+
     make -C go/src/${goPackagePath}
   '';
 
   installPhase = ''
-    make install PREFIX="$out" -C go/src/${goPackagePath}
+    make install PREFIX="$out" PAM_MODULE_DIR="$out/lib/security" -C go/src/${goPackagePath}
     remove-references-to -t ${go} $out/lib/deepin-daemon/*
-    searchHardCodedPaths $out
   '';
 
   postFixup = ''
     # wrapGAppsHook does not work with binaries outside of $out/bin or $out/libexec
     for binary in $out/lib/deepin-daemon/*; do
-      wrapGApp "$binary"
+      if [ -x $binary -a ! -d $binary ]; then
+        wrapGApp "$binary"
+      fi
     done
 
     searchHardCodedPaths $out  # debugging
diff --git a/pkgs/desktops/deepin/dde-daemon/deps.nix b/pkgs/desktops/deepin/dde-daemon/deps.nix
index bcc5ab81808f..36f4cd14b8cb 100644
--- a/pkgs/desktops/deepin/dde-daemon/deps.nix
+++ b/pkgs/desktops/deepin/dde-daemon/deps.nix
@@ -36,6 +36,15 @@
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
     goPackagePath = "github.com/gosexy/gettext";
     fetch = {
@@ -45,13 +54,58 @@
       sha256 = "0asphx8nd7zmp88wk6aakk5292np7yw73akvfdvlvs9q5r5ahkgi";
     };
   }
+  {
+    goPackagePath = "github.com/jinzhu/gorm";
+    fetch = {
+      type = "git";
+      url = "https://github.com/jinzhu/gorm";
+      rev = "6f4358eeb5e3df768c182ae54d90ceacff0880a8";
+      sha256 = "1nnbxs337238gx0d9rg643m5jwpz005ki91g5did7rwvk7bbsly9";
+    };
+  }
+  {
+    goPackagePath = "github.com/jinzhu/inflection";
+    fetch = {
+      type = "git";
+      url = "https://github.com/jinzhu/inflection";
+      rev = "970f05d9c0e1f5c179cedc3a0ad94010958733ab";
+      sha256 = "15flpp2llgfxj52pl7zwv88pbb8h4k6dskvx7bckpijhyasrdlbv";
+    };
+  }
+  {
+    goPackagePath = "github.com/kelvins/sunrisesunset";
+    fetch = {
+      type = "git";
+      url = "https://github.com/kelvins/sunrisesunset";
+      rev = "14f1915ad4b4fc68cdf3c144e39293993e21c67c";
+      sha256 = "16w0hddnbmhdcdi9l4mc6q692ywvmpw749r9c2308rz8638wkdxx";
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
+    };
+  }
+  {
+    goPackagePath = "github.com/mattn/go-sqlite3";
+    fetch = {
+      type = "git";
+      url = "https://github.com/mattn/go-sqlite3";
+      rev = "4c2df3cc4614a8001c1afdebcbda0fcf6e045719";
+      sha256 = "0zvrv64v8fifnfprvz2bqc6ws897crzwfxkv8m6sk8nhi4ldy1in";
+    };
+  }
+  {
+    goPackagePath = "github.com/mozillazg/go-pinyin";
+    fetch = {
+      type = "git";
+      url = "https://github.com/mozillazg/go-pinyin";
+      rev = "9c8aa843ac77cadf021a7425bfeb838285f9164c";
+      sha256 = "0fwf16c7in644ymi6bn8j5snzsxrym3si1kqi46bsvk3bljagq7c";
     };
   }
   {
@@ -59,8 +113,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/msteinert/pam";
-      rev = "f29b9f28d6f9a1f6c4e6fd5db731999eb946574b";
-      sha256 = "1v5z51mgyz2glm7v0mg60xs1as88wx6cqhys2khc5d3khkr8q0qp";
+      rev = "913b8f8cdf8bd820401708cf4f5e50d423009577";
+      sha256 = "14dyzanf517dplpy7di9qd1d2n176ff369rhz4sgqzgs45cmrmhi";
     };
   }
   {
@@ -72,13 +126,40 @@
       sha256 = "005cpiwq28krbjf0zjwpfh63rp4s4is58700idn24fs3g7wdbwya";
     };
   }
+  {
+    goPackagePath = "github.com/rickb777/date";
+    fetch = {
+      type = "git";
+      url = "https://github.com/rickb777/date";
+      rev = "6b66972b7ef2cb8830df566a59944ab2c5231819";
+      sha256 = "1nyh9ysp6pscypf2yifw1621vz2n1xn46yr25m2bmiyhrz495xal";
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
+  {
+    goPackagePath = "github.com/teambition/rrule-go";
+    fetch = {
+      type = "git";
+      url = "https://github.com/teambition/rrule-go";
+      rev = "5a7db71efe3ace8cf0dbdc225e590a716d027087";
+      sha256 = "0aj1a01czswh5w331064fgvx2dr0g7kzgwa6vk6qjfsbxpvl47qc";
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
@@ -86,8 +167,8 @@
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
@@ -95,8 +176,17 @@
     fetch = {
       type = "git";
       url = "https://go.googlesource.com/text";
-      rev = "4b67af870c6ffd08258ef1202f371aebccaf7b68";
-      sha256 = "01mhy1xs2dh18kp6wdk1xnb34lbzv2qkvdwj7w5ha2qgm5rrm4ik";
+      rev = "23ae387dee1f90d29a23c0e87ee0b46038fbed0e";
+      sha256 = "19pihqm3phyndmiw6i42pdv6z1rbvlqlsnhsyqf9gsnn0qnmqqlh";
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
   {
@@ -108,4 +198,13 @@
       sha256 = "0mndnv3hdngr3bxp7yxfd47cas4prv98sqw534mx7vp38gd88n5r";
     };
   }
+  {
+    goPackagePath = "gopkg.in/yaml.v2";
+    fetch = {
+      type = "git";
+      url = "https://gopkg.in/yaml.v2";
+      rev = "0b1645d91e851e735d3e23330303ce81f70adbe3";
+      sha256 = "1md0hlyd9s6myv3663i9l59y74n4xjazifmmyxn43g86fgkc5lzj";
+    };
+  }
 ]
