From: =?utf-8?q?Federico_Dami=C3=A1n_Schonborn?= <fdschonborn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valent: init at unstable-2023-03-02
Date: Sun, 26 Feb 2023 08:41:46 +0000
Message-ID: <218401.patch.9acd60aa46f2@nixpkgs.nixlore.dev>
In-Reply-To: <218401@nixpkgs.nixlore.dev>
References: <218401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218401/commits/9acd60aa46f21b69bb96842daac48c4414eaac89
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Federico Damián Schonborn <fdschonborn@gmail.com>
---
 pkgs/applications/misc/valent/default.nix | 67 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 +
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/applications/misc/valent/default.nix

diff --git a/pkgs/applications/misc/valent/default.nix b/pkgs/applications/misc/valent/default.nix
new file mode 100644
index 000000000000..ebd5a7a7502e
--- /dev/null
+++ b/pkgs/applications/misc/valent/default.nix
@@ -0,0 +1,67 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, desktop-file-utils
+, meson
+, ninja
+, pkg-config
+, wrapGAppsHook
+, evolution-data-server-gtk4
+, glib
+, gnutls
+, gst_all_1
+, json-glib
+, libadwaita
+, libpeas
+, libportal-gtk4
+, pulseaudio
+, sqlite
+}:
+
+stdenv.mkDerivation rec {
+  pname = "valent";
+  version = "unstable-2023-03-02";
+
+  src = fetchFromGitHub {
+    owner = "andyholmes";
+    repo = "valent";
+    rev = "4b60f28f46bc948c5f3b30189bb9b5fbe29d2745";
+    fetchSubmodules = true;
+    sha256 = "sha256-ltf/srQLqtqE71sxEh7VTQqXy2wOpTSdGDsjITOt3f8=";
+  };
+
+  nativeBuildInputs = [
+    desktop-file-utils
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook
+  ];
+
+  buildInputs = [
+    evolution-data-server-gtk4
+    glib
+    gnutls
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    json-glib
+    libadwaita
+    libpeas
+    libportal-gtk4
+    pulseaudio
+    sqlite
+  ];
+
+  mesonFlags = [
+    "-Dplugin_bluez=true"
+  ];
+
+  meta = with lib; {
+    description = "An implementation of the KDE Connect protocol, built on GNOME platform libraries";
+    homepage = "https://github.com/andyholmes/valent/";
+    changelog = "https://github.com/andyholmes/valent/blob/${src.rev}/CHANGELOG.md";
+    license = with licenses; [ gpl3Plus cc0 ];
+    maintainers = with maintainers; [ federicoschonborn ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c2507fd63424..67db24e72d99 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38561,6 +38561,8 @@ with pkgs;
 
   unixcw = libsForQt5.callPackage ../applications/radio/unixcw { };
 
+  valent = callPackage ../applications/misc/valent { };
+
   vault = callPackage ../tools/security/vault { };
 
   vault-medusa = callPackage ../tools/security/vault-medusa { };
