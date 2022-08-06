From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpanel: init at 1.0.alpha1
Date: Sat, 06 Aug 2022 14:25:27 +0000
Message-ID: <185416.patch.9d0fd85b52d5@nixpkgs.nixlore.dev>
In-Reply-To: <185416@nixpkgs.nixlore.dev>
References: <185416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185416/commits/9d0fd85b52d5d5373c16169102dee147556127aa
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libpanel/default.nix            | 52 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/libraries/libpanel/default.nix

diff --git a/pkgs/development/libraries/libpanel/default.nix b/pkgs/development/libraries/libpanel/default.nix
new file mode 100644
index 000000000000..780aa7f3a055
--- /dev/null
+++ b/pkgs/development/libraries/libpanel/default.nix
@@ -0,0 +1,52 @@
+{ lib
+, stdenv
+, fetchFromGitLab
+, cmake
+, pkg-config
+, glib
+, gtk4
+, libadwaita
+, gobject-introspection
+, meson
+, ninja
+, vala
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libpanel";
+  version = "1.0.alpha1";
+
+  # outputs = [ "out" "dev" "devdoc" ];
+  # outputBin = "devdoc"; # demo app
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "GNOME";
+    repo = pname;
+    rev = version;
+    hash = "sha256-jN+NIJxvrAtuH8DN/pdWEmy+/BfXR7Cw2X/MBbLlT/s=";
+  };
+
+  nativeBuildInputs = [
+    # cmake
+    pkg-config
+    glib
+    meson
+    ninja
+    vala
+  ];
+
+  buildInputs = [
+    gtk4
+    libadwaita
+    gobject-introspection
+  ];
+
+  meta = with lib; {
+    description = "A dock/panel library for GTK 4";
+    homepage = "https://gitlab.gnome.org/GNOME/libpanel";
+    license = licenses.lgpl3Plus;
+    maintainers = teams.gnome.members ++ (with maintainers; [ magnetophon ]);
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aac309c23b2c..c894a95ad6db 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19626,6 +19626,8 @@ with pkgs;
 
   libpostal = callPackage ../development/libraries/libpostal { };
 
+  libpanel = callPackage ../development/libraries/libpanel { };
+
   libpaper = callPackage ../development/libraries/libpaper { };
 
   libpfm = callPackage ../development/libraries/libpfm { };
