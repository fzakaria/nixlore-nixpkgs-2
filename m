From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buzztrax: init at unstable-2022-01-26
Date: Mon, 22 May 2023 07:13:02 +0000
Message-ID: <233364.patch.34ba35cd534c@nixpkgs.nixlore.dev>
In-Reply-To: <233364@nixpkgs.nixlore.dev>
References: <233364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233364/commits/34ba35cd534c6256847dc10337d0eed4d02a97b0
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/buzztrax/default.nix | 57 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/applications/audio/buzztrax/default.nix

diff --git a/pkgs/applications/audio/buzztrax/default.nix b/pkgs/applications/audio/buzztrax/default.nix
new file mode 100644
index 000000000000..16d902b9402b
--- /dev/null
+++ b/pkgs/applications/audio/buzztrax/default.nix
@@ -0,0 +1,57 @@
+{ stdenv, lib, fetchFromGitHub, wrapGAppsHook, makeFontsConf
+, autoreconfHook, gtk-doc, intltool, libtool, pkg-config, yelp-tools, itstool
+, gst_all_1
+, glib, libgsf, libxml2
+, clutter-gtk, gtk2
+, orc, fluidsynth
+}:
+
+stdenv.mkDerivation {
+
+  pname = "buzztrax";
+  version = "unstable-2022-01-26";
+
+  src = fetchFromGitHub {
+    owner = "Buzztrax";
+    repo = "buzztrax";
+    rev = "833287c6a06bddc922cd346d6f0fcec7a882aee5";
+    hash = "sha256-iI6m+zBWDDBjmeuU9Nm4aIbEKfaPe36APPktdjznQpU=";
+  };
+
+  postPatch = ''
+    touch AUTHORS
+  '';
+
+  # 'g_memdup' is deprecated: Use 'g_memdup2' instead
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations";
+
+
+  nativeBuildInputs = [
+    autoreconfHook gtk-doc intltool libtool pkg-config
+    wrapGAppsHook yelp-tools itstool
+  ];
+
+  buildInputs = [
+
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    glib libgsf libxml2
+    clutter-gtk gtk2
+
+    ## Optional
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-plugins-ugly
+    orc
+    fluidsynth
+  ];
+
+  meta = with lib; {
+    description = "Buzztrax is a modular music composer for Linux.";
+    homepage = "https://www.buzztrax.org/";
+    license = licenses.lgpl21Plus;
+    maintainers = [ maintainers.bendlas ];
+    platforms = platforms.unix;
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4ccc1d0f64af..41db6aae596c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29506,6 +29506,8 @@ with pkgs;
 
   bottles-unwrapped = callPackage ../applications/misc/bottles { };
 
+  buzztrax = callPackage ../applications/audio/buzztrax { };
+
   brave = callPackage ../applications/networking/browsers/brave { };
 
   break-time = callPackage ../applications/misc/break-time { };
