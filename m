From: "brecert" <me@bree.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] textpieces: init at 2.3.3
Date: Thu, 04 Nov 2021 03:47:36 +0000
Message-ID: <144574.patch.99f1599c2e64@nixpkgs.nixlore.dev>
In-Reply-To: <144574@nixpkgs.nixlore.dev>
References: <144574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144574/commits/99f1599c2e643e35d8991bcf2b43f79d9b4d09e8
X-GitHub-Login: brecert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/textpieces/default.nix | 82 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 84 insertions(+)
 create mode 100644 pkgs/applications/misc/textpieces/default.nix

diff --git a/pkgs/applications/misc/textpieces/default.nix b/pkgs/applications/misc/textpieces/default.nix
new file mode 100644
index 000000000000..47ac5c383104
--- /dev/null
+++ b/pkgs/applications/misc/textpieces/default.nix
@@ -0,0 +1,82 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, python39
+, appstream-glib
+, desktop-file-utils
+, gtk3
+, gtksourceview5
+, gobject-introspection
+, meson
+, ninja
+, pkg-config
+, vala
+, wrapGAppsHook4
+, glib
+, gtk4
+, json-glib
+, libadwaita
+, libgee
+, wayland
+, nix-update-script
+}:
+let
+  pythonEnv = python39.withPackages (p: [ p.pyyaml ]);
+in
+stdenv.mkDerivation rec {
+  pname = "textpieces";
+  version = "2.3.3";
+
+  src = fetchFromGitHub {
+    owner = "liferooter";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-x0zUx8RhSI4mulbv/zTWV7OGNI0gbcdf9pgl0bwH71w=";
+  };
+
+  nativeBuildInputs = [
+    appstream-glib
+    desktop-file-utils
+    gtk3 # for gtk-update-icon-cache
+    gtksourceview5
+    gobject-introspection
+    meson
+    ninja
+    pkg-config
+    pythonEnv
+    vala
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    glib
+    gtk4
+    json-glib
+    libadwaita
+    libgee
+    wayland
+  ];
+
+  runtimeDependencies = [
+    pythonEnv
+  ];
+
+  postPatch = ''
+    patchShebangs build-aux/meson/
+    patchShebangs scripts/
+  '';
+
+  passthru.updateScript = nix-update-script {
+    attrPath = pname;
+  };
+
+  meta = with lib; {
+    description = "A GTK4 app for quick text transformations";
+    longDescription = "A small tool for quick text transformations such as checksums, encoding, decoding and so on.";
+    homepage = "https://github.com/liferooter/textpieces";
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ bree ];
+    mainProgram = "com.github.liferooter.textpieces";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0f110ba95290..ea9b3e96802f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9883,6 +9883,8 @@ with pkgs;
 
   textadept11 = callPackage ../applications/editors/textadept/11 { };
 
+  textpieces = callPackage ../applications/misc/textpieces { };
+
   texworks = libsForQt5.callPackage ../applications/editors/texworks { };
 
   tex-match = callPackage ../tools/typesetting/tex/tex-match { };
