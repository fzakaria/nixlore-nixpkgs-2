From: =?utf-8?q?Daniel_=C8=98erb=C4=83nescu?= <daniel@serbanescu.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-subtitles: init at 1.7.2
Date: Mon, 10 Aug 2020 17:35:03 +0000
Message-ID: <95098.patch.6d693982a76d@nixpkgs.nixlore.dev>
In-Reply-To: <95098@nixpkgs.nixlore.dev>
References: <95098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95098/commits/6d693982a76de0d05a85ee3313b143258dd656ab
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/gnome-subtitles/default.nix         | 89 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 91 insertions(+)
 create mode 100644 pkgs/applications/video/gnome-subtitles/default.nix

diff --git a/pkgs/applications/video/gnome-subtitles/default.nix b/pkgs/applications/video/gnome-subtitles/default.nix
new file mode 100644
index 000000000000..e3d057ac7849
--- /dev/null
+++ b/pkgs/applications/video/gnome-subtitles/default.nix
@@ -0,0 +1,89 @@
+{ stdenv
+, lib
+, fetchFromGitLab
+, autoconf
+, autoreconfHook
+, automake
+, gettext
+, pkg-config
+, intltool
+, itstool
+, libtool
+, mono5
+, yelp-tools
+, wrapGAppsHook
+, enchant2
+, gnome
+, glib
+, gtk3
+, gtk-doc
+, gtk-sharp-3_0
+, gtkspell3
+, gst_all_1
+, libxml2
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gnome-subtitles";
+  version = "1.7.2";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "GNOME";
+    repo = pname;
+    rev = "${pname}-${version}";
+    hash = "sha256-/Rx0Rck3NdaOALoIyFHMwV1Obf+TjfyO/BBIwlm1KxY=";
+  };
+
+  nativeBuildInputs = [
+    wrapGAppsHook
+    gtk-doc
+    autoreconfHook
+    autoconf
+    automake
+    gettext
+    mono5
+    libtool
+    intltool
+    itstool
+    pkg-config
+    yelp-tools
+  ];
+
+  buildInputs = [
+    enchant2
+    gtk3
+    glib
+    libxml2
+    gtk-sharp-3_0
+    gtkspell3
+    gnome.gnome-common
+  ] ++ (with gst_all_1; [
+    gstreamer
+    gst-plugins-base
+    (gst-plugins-good.override {
+      gtkSupport = true;
+    })
+    gst-plugins-bad
+    gst-plugins-ugly
+  ]);
+
+  preConfigure = ''
+    intltoolize
+  '';
+
+  preFixup = ''
+      gappsWrapperArgs+=(
+        --prefix MONO_PATH : "${gtk-sharp-3_0}/lib/mono/gtk-sharp-3.0"
+        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ enchant2 glib gtk3 ]}
+      )
+  '';
+
+  meta = with lib; {
+    description = "Subtitle editor for the GNOME desktop";
+    homepage = "http://gnomesubtitles.org/";
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ dasj19 ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 12e98976b70e..bde515120504 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5892,6 +5892,8 @@ with pkgs;
 
   gnome-photos = callPackage ../applications/graphics/gnome-photos { };
 
+  gnome-subtitles = callPackage ../applications/video/gnome-subtitles { };
+
   gnokii = callPackage ../tools/misc/gnokii { };
 
   gnuapl = callPackage ../development/interpreters/gnu-apl { };
