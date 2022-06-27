From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/24] spaceFM: move to applications/file-managers
Date: Mon, 27 Jun 2022 03:18:09 +0000
Message-ID: <179279.patch.6910e46427c7@nixpkgs.nixlore.dev>
In-Reply-To: <179279@nixpkgs.nixlore.dev>
References: <179279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179279/commits/6910e46427c7719f0f47cdae2b0ed414f1b57e2a
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../file-managers/spacefm/default.nix         | 68 +++++++++++++++++++
 .../file-managers/spacefm/glibc-fix.patch     | 12 ++++
 .../file-managers/spacefm/x11-only.patch      | 10 +++
 pkgs/applications/misc/spacefm/default.nix    | 68 -------------------
 .../applications/misc/spacefm/glibc-fix.patch | 12 ----
 pkgs/applications/misc/spacefm/x11-only.patch | 10 ---
 pkgs/top-level/all-packages.nix               |  2 +-
 7 files changed, 91 insertions(+), 91 deletions(-)
 create mode 100644 pkgs/applications/file-managers/spacefm/default.nix
 create mode 100644 pkgs/applications/file-managers/spacefm/glibc-fix.patch
 create mode 100644 pkgs/applications/file-managers/spacefm/x11-only.patch
 delete mode 100644 pkgs/applications/misc/spacefm/default.nix
 delete mode 100644 pkgs/applications/misc/spacefm/glibc-fix.patch
 delete mode 100644 pkgs/applications/misc/spacefm/x11-only.patch

diff --git a/pkgs/applications/file-managers/spacefm/default.nix b/pkgs/applications/file-managers/spacefm/default.nix
new file mode 100644
index 000000000000..433109cd86af
--- /dev/null
+++ b/pkgs/applications/file-managers/spacefm/default.nix
@@ -0,0 +1,68 @@
+{ pkgs, fetchFromGitHub, lib, stdenv, gtk3, udev, desktop-file-utils
+, shared-mime-info, intltool, pkg-config, wrapGAppsHook, ffmpegthumbnailer
+, jmtpfs, ifuseSupport ? false, ifuse ? null, lsof, udisks2 }:
+
+stdenv.mkDerivation rec {
+  pname = "spacefm";
+  version = "1.0.6";
+
+  src = fetchFromGitHub {
+    owner = "IgnorantGuru";
+    repo = "spacefm";
+    rev = version;
+    sha256 = "089r6i40lxcwzp60553b18f130asspnzqldlpii53smz52kvpirx";
+  };
+
+  patches = [
+    # fix compilation error due to missing include
+    ./glibc-fix.patch
+
+    # restrict GDK backends to only X11
+    ./x11-only.patch
+  ];
+
+  # Workaround build failure on -fno-common toolchains:
+  #   ld: spacefm-item-prop.o:src/settings.h:123: multiple definition of
+  #     `xsets'; vfs/spacefm-vfs-file-info.o:src/settings.h:123: first defined here
+  # TODO: can be removed once https://github.com/IgnorantGuru/spacefm/pull/772
+  # or equivalent is merged upstream.
+  NIX_CFLAGS_COMPILE = "-fcommon";
+
+  configureFlags = [
+    "--with-bash-path=${pkgs.bash}/bin/bash"
+  ];
+
+  preConfigure = ''
+    configureFlags="$configureFlags --sysconfdir=$out/etc"
+  '';
+
+  postInstall = ''
+    rm -f $out/etc/spacefm/spacefm.conf
+    ln -s /etc/spacefm/spacefm.conf $out/etc/spacefm/spacefm.conf
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(--prefix XDG_DATA_DIRS : "${shared-mime-info}/share")
+  '';
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    gtk3 udev desktop-file-utils shared-mime-info intltool
+    wrapGAppsHook ffmpegthumbnailer jmtpfs lsof udisks2
+  ] ++ (if ifuseSupport then [ ifuse ] else []);
+  # Introduced because ifuse doesn't build due to CVEs in libplist
+  # Revert when libplist builds again…
+
+  meta = with lib;  {
+    description = "A multi-panel tabbed file manager";
+    longDescription = ''
+      Multi-panel tabbed file and desktop manager for Linux
+      with built-in VFS, udev- or HAL-based device manager,
+      customizable menu system, and bash integration
+    '';
+    homepage = "http://ignorantguru.github.io/spacefm/";
+    platforms = platforms.linux;
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ jagajaga obadz ];
+  };
+}
diff --git a/pkgs/applications/file-managers/spacefm/glibc-fix.patch b/pkgs/applications/file-managers/spacefm/glibc-fix.patch
new file mode 100644
index 000000000000..b8e9f1e9195e
--- /dev/null
+++ b/pkgs/applications/file-managers/spacefm/glibc-fix.patch
@@ -0,0 +1,12 @@
+diff --git a/src/main.c b/src/main.c
+index 27f5614..2b45708 100644
+--- a/src/main.c
++++ b/src/main.c
+@@ -23,6 +23,7 @@
+ #include <sys/types.h>
+ #include <sys/socket.h>
+ #include <sys/un.h>
++#include <sys/sysmacros.h>
+ 
+ #include <signal.h>
+ 
diff --git a/pkgs/applications/file-managers/spacefm/x11-only.patch b/pkgs/applications/file-managers/spacefm/x11-only.patch
new file mode 100644
index 000000000000..1b2f9f145824
--- /dev/null
+++ b/pkgs/applications/file-managers/spacefm/x11-only.patch
@@ -0,0 +1,10 @@
+--- a/src/main.c	2021-02-09 13:54:32.847364236 +0100
++++ b/src/main.c	2021-02-09 10:41:51.541203271 +0100
+@@ -1350,6 +1351,7 @@
+                 vfs_file_monitor_clean();
+                 return 1;
+             }
++            gdk_set_allowed_backends("x11");
+             gtk_init (&argc, &argv);
+             int ret = custom_dialog_init( argc, argv );
+             if ( ret != 0 )
diff --git a/pkgs/applications/misc/spacefm/default.nix b/pkgs/applications/misc/spacefm/default.nix
deleted file mode 100644
index 433109cd86af..000000000000
--- a/pkgs/applications/misc/spacefm/default.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{ pkgs, fetchFromGitHub, lib, stdenv, gtk3, udev, desktop-file-utils
-, shared-mime-info, intltool, pkg-config, wrapGAppsHook, ffmpegthumbnailer
-, jmtpfs, ifuseSupport ? false, ifuse ? null, lsof, udisks2 }:
-
-stdenv.mkDerivation rec {
-  pname = "spacefm";
-  version = "1.0.6";
-
-  src = fetchFromGitHub {
-    owner = "IgnorantGuru";
-    repo = "spacefm";
-    rev = version;
-    sha256 = "089r6i40lxcwzp60553b18f130asspnzqldlpii53smz52kvpirx";
-  };
-
-  patches = [
-    # fix compilation error due to missing include
-    ./glibc-fix.patch
-
-    # restrict GDK backends to only X11
-    ./x11-only.patch
-  ];
-
-  # Workaround build failure on -fno-common toolchains:
-  #   ld: spacefm-item-prop.o:src/settings.h:123: multiple definition of
-  #     `xsets'; vfs/spacefm-vfs-file-info.o:src/settings.h:123: first defined here
-  # TODO: can be removed once https://github.com/IgnorantGuru/spacefm/pull/772
-  # or equivalent is merged upstream.
-  NIX_CFLAGS_COMPILE = "-fcommon";
-
-  configureFlags = [
-    "--with-bash-path=${pkgs.bash}/bin/bash"
-  ];
-
-  preConfigure = ''
-    configureFlags="$configureFlags --sysconfdir=$out/etc"
-  '';
-
-  postInstall = ''
-    rm -f $out/etc/spacefm/spacefm.conf
-    ln -s /etc/spacefm/spacefm.conf $out/etc/spacefm/spacefm.conf
-  '';
-
-  preFixup = ''
-    gappsWrapperArgs+=(--prefix XDG_DATA_DIRS : "${shared-mime-info}/share")
-  '';
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    gtk3 udev desktop-file-utils shared-mime-info intltool
-    wrapGAppsHook ffmpegthumbnailer jmtpfs lsof udisks2
-  ] ++ (if ifuseSupport then [ ifuse ] else []);
-  # Introduced because ifuse doesn't build due to CVEs in libplist
-  # Revert when libplist builds again…
-
-  meta = with lib;  {
-    description = "A multi-panel tabbed file manager";
-    longDescription = ''
-      Multi-panel tabbed file and desktop manager for Linux
-      with built-in VFS, udev- or HAL-based device manager,
-      customizable menu system, and bash integration
-    '';
-    homepage = "http://ignorantguru.github.io/spacefm/";
-    platforms = platforms.linux;
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ jagajaga obadz ];
-  };
-}
diff --git a/pkgs/applications/misc/spacefm/glibc-fix.patch b/pkgs/applications/misc/spacefm/glibc-fix.patch
deleted file mode 100644
index b8e9f1e9195e..000000000000
--- a/pkgs/applications/misc/spacefm/glibc-fix.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/src/main.c b/src/main.c
-index 27f5614..2b45708 100644
---- a/src/main.c
-+++ b/src/main.c
-@@ -23,6 +23,7 @@
- #include <sys/types.h>
- #include <sys/socket.h>
- #include <sys/un.h>
-+#include <sys/sysmacros.h>
- 
- #include <signal.h>
- 
diff --git a/pkgs/applications/misc/spacefm/x11-only.patch b/pkgs/applications/misc/spacefm/x11-only.patch
deleted file mode 100644
index 1b2f9f145824..000000000000
--- a/pkgs/applications/misc/spacefm/x11-only.patch
+++ /dev/null
@@ -1,10 +0,0 @@
---- a/src/main.c	2021-02-09 13:54:32.847364236 +0100
-+++ b/src/main.c	2021-02-09 10:41:51.541203271 +0100
-@@ -1350,6 +1351,7 @@
-                 vfs_file_monitor_clean();
-                 return 1;
-             }
-+            gdk_set_allowed_backends("x11");
-             gtk_init (&argc, &argv);
-             int ret = custom_dialog_init( argc, argv );
-             if ( ret != 0 )
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 90625fadaaf8..e1223834292e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10640,7 +10640,7 @@ with pkgs;
       Carbon Cocoa ScriptingBridge SkyLight;
   };
 
-  spaceFM = callPackage ../applications/misc/spacefm { };
+  spaceFM = callPackage ../applications/file-managers/spacefm { };
 
   speech-denoiser = callPackage ../applications/audio/speech-denoiser {};
 
