From: "Yury Bulka" <setthemfree@privacyrequired.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] add obs-gstreamer plugin
Date: Tue, 28 Jul 2020 10:23:49 +0000
Message-ID: <94067.patch.a4ec22b4e86e@nixpkgs.nixlore.dev>
In-Reply-To: <94067@nixpkgs.nixlore.dev>
References: <94067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94067/commits/a4ec22b4e86ef964049a0cbb4119a1afe98ca0f4
X-GitHub-Login: yurkobb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/obs-studio/obs-gstreamer.nix        | 32 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/applications/video/obs-studio/obs-gstreamer.nix

diff --git a/pkgs/applications/video/obs-studio/obs-gstreamer.nix b/pkgs/applications/video/obs-studio/obs-gstreamer.nix
new file mode 100644
index 000000000000..4cbab5099001
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/obs-gstreamer.nix
@@ -0,0 +1,32 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, gstreamer
+, gst-plugins-base
+, pkgconfig
+, meson
+, ninja
+, obs-studio
+}:
+
+stdenv.mkDerivation rec {
+  pname = "obs-gstreamer";
+  version = "v0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "fzwoch";
+    repo = "obs-gstreamer";
+    rev = version;
+    sha256 = "1szfx5p2lb953blzw7prfd0nngjlwv2wn7jmnwvlssc9ci6jl6s8";
+  };
+
+  nativeBuildInputs = [ meson ninja pkgconfig ];
+  buildInputs = [ obs-studio gstreamer gst-plugins-base ];
+
+  meta = with lib; {
+    description = "GStreamer OBS Studio plugin";
+    homepage = "https://github.com/fzwoch/obs-gstreamer";
+    license = licenses.gpl2;
+    platforms = [ "x86_64-linux" "i686-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4ba74b4ae62f..9f240fa8b251 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21727,6 +21727,10 @@ in
     inherit (gnome2) libglade;
   };
 
+  obs-gstreamer = callPackage ../applications/video/obs-studio/obs-gstreamer.nix {
+    inherit (gst_all_1) gstreamer gst-plugins-base;
+  };
+
   obs-linuxbrowser = callPackage ../applications/video/obs-studio/linuxbrowser.nix { };
 
   obs-studio = libsForQt5.callPackage ../applications/video/obs-studio { };
