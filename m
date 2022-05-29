From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swaysettings: init at 2022-05-25
Date: Sun, 29 May 2022 01:29:41 +0000
Message-ID: <175218.patch.e52caaa8c07b@nixpkgs.nixlore.dev>
In-Reply-To: <175218@nixpkgs.nixlore.dev>
References: <175218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175218/commits/e52caaa8c07b18ecb81a7fa1c9b659e7b9226394
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/swaysettings/default.nix             | 77 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 79 insertions(+)
 create mode 100644 pkgs/applications/misc/swaysettings/default.nix

diff --git a/pkgs/applications/misc/swaysettings/default.nix b/pkgs/applications/misc/swaysettings/default.nix
new file mode 100644
index 000000000000..c1e788142153
--- /dev/null
+++ b/pkgs/applications/misc/swaysettings/default.nix
@@ -0,0 +1,77 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, accountsservice
+, appstream-glib
+, desktop-file-utils
+, gettext
+, glib
+, gobject-introspection
+, gsettings-desktop-schemas
+, pantheon
+, gtk-layer-shell
+, gtk3
+, json-glib
+, libgee
+, libhandy
+, libxml2
+, meson
+, ninja
+, pkg-config
+, python3
+, sway
+, vala
+, wrapGAppsHook
+, xkeyboardconfig
+}:
+
+stdenv.mkDerivation rec {
+  pname = "swaysettings";
+  version = "2022-05-25";
+
+  src = fetchFromGitHub {
+    owner = "ErikReider";
+    repo = "SwaySettings";
+    rev = "c60a235061faf68ca1cf24d22b2aed73eb31e6c0";
+    hash = "sha256-EVGY4LbiH+RB56sYGOkYCdOc01LqbJIg9mJjgvFd4oY=";
+  };
+
+  nativeBuildInputs = [
+    appstream-glib
+    desktop-file-utils
+    gettext
+    meson
+    ninja
+    pkg-config
+    python3
+    vala
+    wrapGAppsHook
+  ];
+
+  buildInputs = [
+    accountsservice
+    glib
+    gobject-introspection
+    gsettings-desktop-schemas
+    pantheon.granite
+    gtk-layer-shell
+    gtk3
+    json-glib
+    libgee
+    libhandy
+    libxml2
+    xkeyboardconfig
+  ];
+
+  postPatch = ''
+    patchShebangs ./build-aux/meson/postinstall.py
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/ErikReider/SwaySettings";
+    description = "A GUI for configuring your sway desktop";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ AndersonTorres ];
+    inherit (sway.meta) platforms;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fa41be37c439..e9640edc6ab2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27193,6 +27193,8 @@ with pkgs;
 
   swaynotificationcenter = callPackage ../applications/misc/swaynotificationcenter { };
 
+  swaysettings = callPackage ../applications/misc/swaysettings { };
+
   tiramisu = callPackage ../applications/misc/tiramisu { };
 
   rootbar = callPackage ../applications/misc/rootbar {};
