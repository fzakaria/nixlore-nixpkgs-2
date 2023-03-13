From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valent: init at unstable-2023-03-08
Date: Mon, 13 Mar 2023 22:38:03 +0000
Message-ID: <221080.patch.e4cf2c884651@nixpkgs.nixlore.dev>
In-Reply-To: <221080@nixpkgs.nixlore.dev>
References: <221080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221080/commits/e4cf2c88465194092f1dd3b30facc82fa00fad4b
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/valent/default.nix             | 73 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 75 insertions(+)
 create mode 100755 pkgs/applications/networking/valent/default.nix

diff --git a/pkgs/applications/networking/valent/default.nix b/pkgs/applications/networking/valent/default.nix
new file mode 100755
index 000000000000..30393e676a2a
--- /dev/null
+++ b/pkgs/applications/networking/valent/default.nix
@@ -0,0 +1,73 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, meson
+, pkg-config
+, cmake
+, ninja
+, wrapGAppsHook4
+, desktop-file-utils
+, glib
+, glib-networking
+, gdk-pixbuf
+, libadwaita
+, sqlite
+, gnutls
+, libportal-gtk4
+, evolution-data-server
+, json-glib
+, libpeas
+, gst_all_1
+, libsysprof-capture
+, libpulseaudio
+}:
+
+stdenv.mkDerivation rec {
+  pname = "valent";
+  version = "unstable-2023-03-08";
+
+  src = fetchFromGitHub {
+    owner = "andyholmes";
+    repo = pname;
+    rev = "401fda881bc17d2424a621d41c9345f5e9e4f689";
+    hash = "sha256-8TGl+U0tdR6jCTURATY86SxnjU6UiZUyMLrrmKPyvKw=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    meson
+    pkg-config
+    cmake
+    ninja
+    wrapGAppsHook4
+    desktop-file-utils
+  ];
+
+  buildInputs = [
+    glib
+    glib-networking
+    gdk-pixbuf
+    libadwaita
+    sqlite
+    gnutls
+    libportal-gtk4
+    evolution-data-server
+    json-glib
+    libpeas
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-ugly
+    gst_all_1.gstreamer
+    libsysprof-capture
+    libpulseaudio
+  ];
+
+  meta = with lib; {
+    description = "Connect, control and sync devices";
+    homepage = "https://github.com/andyholmes/valent";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ aleksana ];
+    mainProgram = "valent";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a8be984dab74..c152fc05fe37 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33954,6 +33954,8 @@ with pkgs;
 
   utox = callPackage ../applications/networking/instant-messengers/utox { };
 
+  valent = callPackage ../applications/networking/valent { };
+
   valentina = libsForQt5.callPackage ../applications/misc/valentina { };
 
   vbindiff = callPackage ../applications/editors/vbindiff { };
