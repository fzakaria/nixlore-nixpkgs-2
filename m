From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pavucontrol: use gitlab source, clean up
Date: Tue, 19 Oct 2021 16:38:39 +0000
Message-ID: <142236.patch.c246c1272878@nixpkgs.nixlore.dev>
In-Reply-To: <142236@nixpkgs.nixlore.dev>
References: <142236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142236/commits/c246c12728787bb86ee18a8c9102fb024976036f
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/pavucontrol/default.nix             | 52 ++++++++++---------
 1 file changed, 27 insertions(+), 25 deletions(-)

diff --git a/pkgs/applications/audio/pavucontrol/default.nix b/pkgs/applications/audio/pavucontrol/default.nix
index 41e5eeb8229a..dd89c21d1ba9 100644
--- a/pkgs/applications/audio/pavucontrol/default.nix
+++ b/pkgs/applications/audio/pavucontrol/default.nix
@@ -1,53 +1,55 @@
-{ fetchurl
-, fetchpatch
-, lib
+{ lib
 , stdenv
-, pkg-config
+, fetchFromGitLab
+, autoreconfHook
 , intltool
-, libpulseaudio
+, pkg-config
+, wrapGAppsHook
+, gnome
 , gtkmm3
-, libsigcxx
-, libcanberra-gtk3
 , json-glib
-, gnome
-, wrapGAppsHook
+, libcanberra-gtk3
+, libpulseaudio
+, libsigcxx
 }:
 
 stdenv.mkDerivation rec {
   pname = "pavucontrol";
   version = "5.0";
 
-  src = fetchurl {
-    url = "https://freedesktop.org/software/pulseaudio/${pname}/${pname}-${version}.tar.xz";
-    sha256 = "sha256-zityw7XxpwrQ3xndgXUPlFW9IIcNHTo20gU2ry6PTno=";
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    owner = "pulseaudio";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-0HfwqU58OsWOdbNKENQoFiW3nf9LEJog/wGiqMUvYCU=";
   };
 
+  nativeBuildInputs = [
+    autoreconfHook
+    intltool
+    pkg-config
+    wrapGAppsHook
+  ];
+
   buildInputs = [
-    libpulseaudio
+    gnome.adwaita-icon-theme
     gtkmm3
-    libsigcxx
-    libcanberra-gtk3
     json-glib
-    gnome.adwaita-icon-theme
+    libcanberra-gtk3
+    libpulseaudio
+    libsigcxx
   ];
 
-  nativeBuildInputs = [ pkg-config intltool wrapGAppsHook ];
-
-  configureFlags = [ "--disable-lynx" ];
-
   meta = with lib; {
     description = "PulseAudio Volume Control";
-
     longDescription = ''
       PulseAudio Volume Control (pavucontrol) provides a GTK
       graphical user interface to connect to a PulseAudio server and
       easily control the volume of all clients, sinks, etc.
     '';
-
     homepage = "http://freedesktop.org/software/pulseaudio/pavucontrol/";
-
-    license = lib.licenses.gpl2Plus;
-
+    license = licenses.gpl2Plus;
     maintainers = with maintainers; [ abbradar globin ];
     platforms = platforms.linux;
   };
