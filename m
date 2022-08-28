From: =?utf-8?q?Anselm_Sch=C3=BCler?= <mail@anselmschueler.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] blackbox-terminal: init at 0.12.0
Date: Sun, 28 Aug 2022 10:44:14 +0000
Message-ID: <188609.patch.7f357eb01bf1@nixpkgs.nixlore.dev>
In-Reply-To: <188609@nixpkgs.nixlore.dev>
References: <188609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188609/commits/7f357eb01bf1721ddd5529d6deb6b95c4f177e38
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blackbox-terminal/default.nix             | 85 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               | 42 +++++++++
 2 files changed, 127 insertions(+)
 create mode 100644 pkgs/applications/terminal-emulators/blackbox-terminal/default.nix

diff --git a/pkgs/applications/terminal-emulators/blackbox-terminal/default.nix b/pkgs/applications/terminal-emulators/blackbox-terminal/default.nix
new file mode 100644
index 000000000000..18d83f206588
--- /dev/null
+++ b/pkgs/applications/terminal-emulators/blackbox-terminal/default.nix
@@ -0,0 +1,85 @@
+{ stdenv
+, lib
+, fetchFromGitLab
+, fetchpatch
+, meson
+, ninja
+, desktop-file-utils
+, gettext
+, glib
+, gtk4
+, gtk3
+, libadwaita
+, libmarble
+, marble
+, pkg-config
+, vala
+, vte
+, json-glib
+, pcre2
+, libxml2
+, librsvg
+, cmake
+, wrapGAppsHook4
+, python3
+, qt5
+}:
+
+stdenv.mkDerivation rec {
+  pname = "blackbox-terminal";
+  version = "0.12.0";
+
+  strictDeps = false;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "raggesilver";
+    repo = "blackbox";
+    rev = "v${version}";
+    hash = "sha256-8u4qHC8+3rKDFNdg5kI48dBgAm3d6ESXN5H9aT/nIBY=";
+  };
+
+  patches = [
+    (fetchpatch {
+      name = "yilozt_launch_fix.diff";
+      url = https://raw.githubusercontent.com/yilozt/pkgbuilds/main/terminal-gtk4-git/launch_fix.diff;
+      sha256 = "sha256-nrA9Fdr++B11h5LedBfvebGxK92HTzdyuSBOOSY3Z44=";
+    })
+  ];
+
+  postPatch = ''
+    patchShebangs /build/source/build-aux/meson/postinstall.py
+  '';
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    gettext
+    desktop-file-utils
+    glib
+    pkg-config
+    vala
+    python3
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    glib
+    gtk4
+    libadwaita
+    libmarble
+    vte
+    json-glib
+    pcre2
+    libxml2
+    librsvg
+  ];
+
+  meta = {
+    description = "A beautiful and simple GTK 4 terminal";
+    homepage = "https://gitlab.gnome.org/raggesilver/blackbox";
+    maintainers = [ lib.maintainers.anselmschueler ];
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7f290de6ae82..1dd6334e581f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1699,6 +1699,48 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) AppKit CoreGraphics CoreServices CoreText Foundation OpenGL;
   };
 
+  blackbox-terminal = callPackage ../applications/terminal-emulators/blackbox-terminal {
+    libadwaita = libadwaita.overrideAttrs (_: {
+      version = "unstable-2022-07-28";
+      src = fetchFromGitLab {
+        domain = "gitlab.gnome.org";
+        owner = "gnome";
+        repo = "libadwaita";
+        rev = "161249fa953fb06a146d8d22612711707ede1ea9";
+        hash = "sha256-RyIUpBB1flkFgzv2X6PlfOxSYWGPtkdehiV7Gf1zprA=";
+      };
+    });
+    libmarble = libmarble.overrideAttrs (attrs: {
+      version = "gtk4-unstable-2022-04-19";
+      src = fetchFromGitLab {
+        domain = "gitlab.com";
+        owner = "raggesilver";
+        repo = "marble";
+        rev = "6dcc6fefa35f0151b0549c01bd774750fe6bdef8";
+        hash = "sha256-0VJ9nyjWOOdLBm3ufleS/xcAS5YsSedJ2NtBjyM3uaY=";
+      };
+      buildInputs = attrs.buildInputs ++ [
+        gtk4
+      ];
+    });
+    vte = vte.overrideAttrs (attrs: {
+      version = "gtk4-unstable-2022-08-09";
+      src = fetchFromGitLab {
+        domain = "gitlab.gnome.org";
+        owner = "gnome";
+        repo = "vte";
+        rev = "70366d113516382038c69f863c9915753041e563";
+        sha256 = "sha256-bwnGz9nTxcGjTbIXSqL23XoWW4PdtrvrIDNn+Vb6c5g=";
+      };
+      propagatedBuildInputs = attrs.propagatedBuildInputs ++ [
+        gtk4
+      ];
+      mesonFlags = attrs.mesonFlags ++ [
+        "-Dgtk4=true"
+      ];
+    });
+  };
+
   contour = libsForQt5.callPackage ../applications/terminal-emulators/contour { fmt = fmt_8; };
 
   cool-retro-term = libsForQt5.callPackage ../applications/terminal-emulators/cool-retro-term { };
