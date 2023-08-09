From: "Mikilio" <official.mikilio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fix(xfce.thunar): Make base package overridable
Date: Wed, 09 Aug 2023 06:54:02 +0000
Message-ID: <248095.patch.5bb93eba2ac3@nixpkgs.nixlore.dev>
In-Reply-To: <248095@nixpkgs.nixlore.dev>
References: <248095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248095/commits/5bb93eba2ac34a737efbd9cc2db606c0c9299ec9
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/xfce/core/thunar/base.nix    | 62 +++++++++++++++
 pkgs/desktops/xfce/core/thunar/default.nix | 91 +++++++++-------------
 pkgs/desktops/xfce/core/thunar/wrapper.nix | 41 ----------
 3 files changed, 98 insertions(+), 96 deletions(-)
 create mode 100644 pkgs/desktops/xfce/core/thunar/base.nix
 delete mode 100644 pkgs/desktops/xfce/core/thunar/wrapper.nix

diff --git a/pkgs/desktops/xfce/core/thunar/base.nix b/pkgs/desktops/xfce/core/thunar/base.nix
new file mode 100644
index 000000000000..7fb97bdd9ad0
--- /dev/null
+++ b/pkgs/desktops/xfce/core/thunar/base.nix
@@ -0,0 +1,62 @@
+{ mkXfceDerivation
+, lib
+, docbook_xsl
+, exo
+, gdk-pixbuf
+, gtk3
+, libgudev
+, libnotify
+, libX11
+, libxfce4ui
+, libxfce4util
+, libxslt
+, pcre
+, xfconf
+, gobject-introspection
+, makeWrapper
+, symlinkJoin
+}:
+
+mkXfceDerivation {
+  category = "xfce";
+  pname = "thunar";
+  version = "4.18.6";
+
+  sha256 = "sha256-7SWpIBGm/YhnQSWYi5BgYjx8WCiEqxZRTagz/cY0p3E=";
+
+  nativeBuildInputs = [
+    docbook_xsl
+    gobject-introspection
+    libxslt
+  ];
+
+  buildInputs = [
+    exo
+    gdk-pixbuf
+    gtk3
+    libX11
+    libgudev
+    libnotify
+    libxfce4ui
+    libxfce4util
+    pcre
+    xfconf
+  ];
+
+  configureFlags = [ "--with-custom-thunarx-dirs-enabled" ];
+
+  # the desktop file … is in an insecure location»
+  # which pops up when invoking desktop files that are
+  # symlinks to the /nix/store
+  #
+  # this error was added by this commit:
+  # https://github.com/xfce-mirror/thunar/commit/1ec8ff89ec5a3314fcd6a57f1475654ddecc9875
+  postPatch = ''
+    sed -i -e 's|thunar_dialogs_show_insecure_program (parent, _(".*"), file, exec)|1|' thunar/thunar-file.c
+  '';
+
+  meta = with lib; {
+    description = "Xfce file manager";
+    maintainers = with maintainers; [ ] ++ teams.xfce.members;
+  };
+}
diff --git a/pkgs/desktops/xfce/core/thunar/default.nix b/pkgs/desktops/xfce/core/thunar/default.nix
index f9e8c86b6310..47fa826d44cb 100644
--- a/pkgs/desktops/xfce/core/thunar/default.nix
+++ b/pkgs/desktops/xfce/core/thunar/default.nix
@@ -1,69 +1,50 @@
-{ mkXfceDerivation
-, lib
-, docbook_xsl
-, exo
-, gdk-pixbuf
-, gtk3
-, libgudev
-, libnotify
-, libX11
-, libxfce4ui
-, libxfce4util
-, libxslt
-, pcre
-, xfconf
-, gobject-introspection
+{ lib
 , makeWrapper
+, callPackage
 , symlinkJoin
+, base ? callPackage ./base.nix {}
 , thunarPlugins ? []
 }:
 
-let unwrapped = mkXfceDerivation {
-  category = "xfce";
-  pname = "thunar";
-  version = "4.18.6";
 
-  sha256 = "sha256-7SWpIBGm/YhnQSWYi5BgYjx8WCiEqxZRTagz/cY0p3E=";
+if thunarPlugins == [] then base
+else symlinkJoin {
 
-  nativeBuildInputs = [
-    docbook_xsl
-    gobject-introspection
-    libxslt
-  ];
+  name = "thunar-with-plugins-${base.version}";
 
-  buildInputs = [
-    exo
-    gdk-pixbuf
-    gtk3
-    libX11
-    libgudev
-    libnotify
-    libxfce4ui
-    libxfce4util
-    pcre
-    xfconf
-  ];
+  paths = [ base ] ++ thunarPlugins;
 
-  configureFlags = [ "--with-custom-thunarx-dirs-enabled" ];
+  nativeBuildInputs = [ makeWrapper ];
 
-  # the desktop file … is in an insecure location»
-  # which pops up when invoking desktop files that are
-  # symlinks to the /nix/store
-  #
-  # this error was added by this commit:
-  # https://github.com/xfce-mirror/thunar/commit/1ec8ff89ec5a3314fcd6a57f1475654ddecc9875
-  postPatch = ''
-    sed -i -e 's|thunar_dialogs_show_insecure_program (parent, _(".*"), file, exec)|1|' thunar/thunar-file.c
+  postBuild = ''
+    wrapProgram "$out/bin/thunar" \
+      --set "THUNARX_DIRS" "$out/lib/thunarx-3"
+
+    wrapProgram "$out/bin/thunar-settings" \
+      --set "THUNARX_DIRS" "$out/lib/thunarx-3"
+
+    # NOTE: we need to remove the folder symlink itself and create
+    # a new folder before trying to substitute any file below.
+    rm -f "$out/lib/systemd/user"
+    mkdir -p "$out/lib/systemd/user"
+
+    # point to wrapped binary in all service files
+    for file in "lib/systemd/user/thunar.service" \
+      "share/dbus-1/services/org.xfce.FileManager.service" \
+      "share/dbus-1/services/org.xfce.Thunar.FileManager1.service" \
+      "share/dbus-1/services/org.xfce.Thunar.service"
+    do
+      rm -f "$out/$file"
+      substitute "${base}/$file" "$out/$file" \
+        --replace "${base}" "$out"
+    done
   '';
 
   meta = with lib; {
-    description = "Xfce file manager";
-    maintainers = with maintainers; [ ] ++ teams.xfce.members;
-  };
-};
+    inherit (base.meta) homepage license platforms maintainers;
 
-in if thunarPlugins == [] then unwrapped
-  else import ./wrapper.nix {
-    inherit makeWrapper symlinkJoin thunarPlugins lib;
-    thunar = unwrapped;
-  }
+    description = base.meta.description + optionalString
+      (0 != length thunarPlugins)
+      " (with plugins: ${concatStringsSep  ", " (map (x: x.name) thunarPlugins)})";
+  };
+}
diff --git a/pkgs/desktops/xfce/core/thunar/wrapper.nix b/pkgs/desktops/xfce/core/thunar/wrapper.nix
deleted file mode 100644
index 43531f201232..000000000000
--- a/pkgs/desktops/xfce/core/thunar/wrapper.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{ lib, makeWrapper, symlinkJoin, thunar, thunarPlugins }:
-
-symlinkJoin {
-  name = "thunar-with-plugins-${thunar.version}";
-
-  paths = [ thunar ] ++ thunarPlugins;
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  postBuild = ''
-    wrapProgram "$out/bin/thunar" \
-      --set "THUNARX_DIRS" "$out/lib/thunarx-3"
-
-    wrapProgram "$out/bin/thunar-settings" \
-      --set "THUNARX_DIRS" "$out/lib/thunarx-3"
-
-    # NOTE: we need to remove the folder symlink itself and create
-    # a new folder before trying to substitute any file below.
-    rm -f "$out/lib/systemd/user"
-    mkdir -p "$out/lib/systemd/user"
-
-    # point to wrapped binary in all service files
-    for file in "lib/systemd/user/thunar.service" \
-      "share/dbus-1/services/org.xfce.FileManager.service" \
-      "share/dbus-1/services/org.xfce.Thunar.FileManager1.service" \
-      "share/dbus-1/services/org.xfce.Thunar.service"
-    do
-      rm -f "$out/$file"
-      substitute "${thunar}/$file" "$out/$file" \
-        --replace "${thunar}" "$out"
-    done
-  '';
-
-  meta = with lib; {
-    inherit (thunar.meta) homepage license platforms maintainers;
-
-    description = thunar.meta.description + optionalString
-      (0 != length thunarPlugins)
-      " (with plugins: ${concatStringsSep  ", " (map (x: x.name) thunarPlugins)})";
-  };
-}
