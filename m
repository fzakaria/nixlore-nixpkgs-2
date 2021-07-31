From: "kvtb" <76634406+kvtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] chromium: use absolute path for dlload() gtk libraries
Date: Sat, 31 Jul 2021 00:56:59 +0000
Message-ID: <132183.patch.7f78f7e69921@nixpkgs.nixlore.dev>
In-Reply-To: <132183@nixpkgs.nixlore.dev>
References: <132183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132183/commits/7f78f7e69921f164062f8fac88cbb23f9658db8a
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With minimal Window Manager (IceWM,...) `chromium` crashes in `CHECK(!check || library)` trying to load gtk libraries
---
 .../networking/browsers/chromium/common.nix            | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 377835489a2b..30b30e5cf78a 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -11,7 +11,7 @@
 , nspr, systemd, libkrb5
 , util-linux, alsa-lib
 , bison, gperf
-, glib, gtk3, dbus-glib
+, glib, gtk3, gtk4 ? null, dbus-glib
 , glibc
 , libXScrnSaver, libXcursor, libXtst, libxshmfence, libGLU, libGL
 , protobuf, speechd, libXdamage, cups
@@ -238,6 +238,14 @@ let
       sed -i -e '/libpci_loader.*Load/s!"\(libpci\.so\)!"${pciutils}/lib/\1!' \
         gpu/config/gpu_info_collector_linux.cc
 
+      sed -i                                -e 's,CHECK(!check || library);,CHECK(!check || library) << library_name;,'            \
+                                            -e 's,"[^"]*libgio-2.0\.so,"${lib.getLib glib}/lib/libgio-2.0.so,'                     \
+                                            -e 's,"[^"]*libgdk_pixbuf-2.0\.so,"${lib.getLib gdk-pixbuf}/lib/libgdk_pixbuf-2.0.so,' \
+                                            -e 's,"[^"]*libgdk-3\.so,"${lib.getLib gtk3}/lib/libgdk-3.so,'                         \
+                                            -e 's,"[^"]*libgtk-3\.so,"${lib.getLib gtk3}/lib/libgtk-3.so,'                         \
+      ${lib.optionalString (gtk4 != null) ''-e 's,"[^"]*libgtk-4\.so,"${lib.getLib gtk4}/lib/libgtk-4.so,' ''}                     \
+                                            ui/gtk/gtk_compat.cc
+
       # Allow to put extensions into the system-path.
       sed -i -e 's,/usr,/run/current-system/sw,' chrome/common/chrome_paths.cc
 
