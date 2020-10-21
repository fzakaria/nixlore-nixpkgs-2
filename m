From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] GNOME 3.38
Date: Wed, 21 Oct 2020 19:24:21 +0000
Message-ID: <98316.c713822449@nixpkgs.nixlore.dev>
In-Reply-To: <98316@nixpkgs.nixlore.dev>
References: <98316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98316#issuecomment-713822449
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used the following patch, it is not even that much rebuilds. The issue is that the crash happens in some thread where the traceback is not very useful. I am also unable to reproduce the crash if I run the compiled g-c-c on Ubuntu (using https://github.com/guibou/nixGL), nor if I run it under valgrind on NixOS.

```patch
diff --git a/pkgs/desktops/gnome-3/apps/cheese/default.nix b/pkgs/desktops/gnome-3/apps/cheese/default.nix
index c4998cc451f..647522f4ae8 100644
--- a/pkgs/desktops/gnome-3/apps/cheese/default.nix
+++ b/pkgs/desktops/gnome-3/apps/cheese/default.nix
@@ -23,7 +23,7 @@
 , gtk-doc
 , adwaita-icon-theme
 , librsvg
-, totem
+# , totem
 , gdk-pixbuf
 , gnome3
 , gnome-desktop
@@ -101,9 +101,10 @@ stdenv.mkDerivation rec {
       --prefix GST_PRESET_PATH : "${gst_all_1.gst-plugins-good}/share/gstreamer-1.0/presets"
       # Thumbnailers
       --prefix XDG_DATA_DIRS : "${gdk-pixbuf}/share"
-      --prefix XDG_DATA_DIRS : "${totem}/share"
     )
   '';
+      # --prefix XDG_DATA_DIRS : "${totem}/share"
+  separateDebugInfo = true;
 
   enableParallelBuilding = true;
 
diff --git a/pkgs/desktops/gnome-3/core/gnome-control-center/default.nix b/pkgs/desktops/gnome-3/core/gnome-control-center/default.nix
index 1300f7a7503..26985dd146e 100644
--- a/pkgs/desktops/gnome-3/core/gnome-control-center/default.nix
+++ b/pkgs/desktops/gnome-3/core/gnome-control-center/default.nix
@@ -152,14 +152,14 @@ stdenv.mkDerivation rec {
 
     # Fix double free when leaving user accounts panel.
     # https://gitlab.gnome.org/GNOME/gnome-control-center/merge_requests/853
+    # (fetchpatch {
+    #   url = "https://gitlab.gnome.org/GNOME/gnome-control-center/commit/e80b4b5f58f448c5a3d38721f7bba32c413d46e7.patch";
+    #   sha256 = "GffsSU/uNS0Fg2lXbOuD/BrWBT4D2VKgWNGifG0FBUw=";
+    # })
     (fetchpatch {
-      url = "https://gitlab.gnome.org/GNOME/gnome-control-center/commit/e80b4b5f58f448c5a3d38721f7bba32c413d46e7.patch";
+      url = "https://gitlab.gnome.org/GNOME/gnome-control-center/commit/4a9dcfaee9c40ca9ffbf0b52663cd47a23fd9f40.patch";
       sha256 = "GffsSU/uNS0Fg2lXbOuD/BrWBT4D2VKgWNGifG0FBUw=";
     })
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/GNOME/gnome-control-center/commit/64686cfee330849945f6ff4dcc43393eb1a6e59c.patch";
-      sha256 = "4VJU0q6qOtGzd/hmDncckInfEjCkC8+lXmDgxwc4VJU=";
-    })
   ];
 
   postPatch = ''
@@ -181,6 +181,12 @@ stdenv.mkDerivation rec {
     done
   '';
 
+  # mesonFlags = [
+  #   "-Dcheese=false"
+  # ];
+
+  separateDebugInfo = true;
+
   passthru = {
     updateScript = gnome3.updateScript {
       packageName = pname;
diff --git a/pkgs/desktops/gnome-3/misc/geary/default.nix b/pkgs/desktops/gnome-3/misc/geary/default.nix
index 6390b03efa3..546000227af 100644
--- a/pkgs/desktops/gnome-3/misc/geary/default.nix
+++ b/pkgs/desktops/gnome-3/misc/geary/default.nix
@@ -40,6 +40,7 @@
 , appstream-glib
 , libytnef
 , libhandy
+, libstemmer
 , gsound
 }:
 
@@ -47,15 +48,16 @@ stdenv.mkDerivation rec {
   pname = "geary";
   version = "3.38.1";
 
-  src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${stdenv.lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "04p8fjkz4xp5afp0ld1m09pnv0zkcx51l7hf23amfrjkk0kj2bp7";
-  };
+  # src = fetchurl {
+  #   url = "mirror://gnome/sources/${pname}/${stdenv.lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
+  #   sha256 = "04p8fjkz4xp5afp0ld1m09pnv0zkcx51l7hf23amfrjkk0kj2bp7";
+  # };
+  src = /home/jtojnar/Projects/geary;
 
-  patches = [
-    # Longer timeout for client test.
-    ./Bump-client-test-timeout-to-300s.patch
-  ];
+  # patches = [
+  #   # Longer timeout for client test.
+  #   ./Bump-client-test-timeout-to-300s.patch
+  # ];
 
   nativeBuildInputs = [
     appstream-glib
@@ -88,6 +90,7 @@ stdenv.mkDerivation rec {
     json-glib
     libgee
     libhandy
+    libstemmer
     libpeas
     libsecret
     libunwind
@@ -104,9 +107,9 @@ stdenv.mkDerivation rec {
     glibcLocales # required by Geary.ImapDb.DatabaseTest/utf8_case_insensitive_collation
   ];
 
-  mesonFlags = [
-    "-Dcontractor=true" # install the contractor file (Pantheon specific)
-  ];
+  # mesonFlags = [
+  #   "-Dcontractor=true" # install the contractor file (Pantheon specific)
+  # ];
 
   # NOTE: Remove `build-auxyaml_to_json.py` when no longer needed, see:
   # https://gitlab.gnome.org/GNOME/geary/commit/f7f72143e0f00ca5e0e6a798691805c53976ae31#0cc1139e3347f573ae1feee5b73dbc8a8a21fcfa
diff --git a/pkgs/development/libraries/clutter-gtk/default.nix b/pkgs/development/libraries/clutter-gtk/default.nix
index 973ae344dc9..d9a31e29b0c 100644
--- a/pkgs/development/libraries/clutter-gtk/default.nix
+++ b/pkgs/development/libraries/clutter-gtk/default.nix
@@ -26,6 +26,7 @@ stdenv.mkDerivation rec {
       packageName = pname;
     };
   };
+  separateDebugInfo = true;
 
   meta = {
     description = "Clutter-GTK";
diff --git a/pkgs/development/libraries/clutter/default.nix b/pkgs/development/libraries/clutter/default.nix
index 8a70a872b9e..036f6649e96 100644
--- a/pkgs/development/libraries/clutter/default.nix
+++ b/pkgs/development/libraries/clutter/default.nix
@@ -34,6 +34,8 @@ stdenv.mkDerivation rec {
     };
   };
 
+  separateDebugInfo = true;
+
   meta = {
     description = "Library for creating fast, dynamic graphical user interfaces";
 
diff --git a/pkgs/development/libraries/cogl/default.nix b/pkgs/development/libraries/cogl/default.nix
index f2a69e87d85..de4ab0c1024 100644
--- a/pkgs/development/libraries/cogl/default.nix
+++ b/pkgs/development/libraries/cogl/default.nix
@@ -64,6 +64,8 @@ in stdenv.mkDerivation rec {
     };
   };
 
+  separateDebugInfo = true;
+
   meta = with stdenv.lib; {
     description = "A small open source library for using 3D graphics hardware for rendering";
     maintainers = with maintainers; [ lovek323 ];
```
