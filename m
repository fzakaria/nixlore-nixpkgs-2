From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obfuscate: init at 0.0.4
Date: Sun, 07 Feb 2021 19:07:17 +0000
Message-ID: <112324.patch.2a5aeabfccc6@nixpkgs.nixlore.dev>
In-Reply-To: <112324@nixpkgs.nixlore.dev>
References: <112324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112324/commits/2a5aeabfccc6dfee6da8b4f29d48c42c8582732d
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/obfuscate/default.nix | 71 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 73 insertions(+)
 create mode 100644 pkgs/applications/misc/obfuscate/default.nix

diff --git a/pkgs/applications/misc/obfuscate/default.nix b/pkgs/applications/misc/obfuscate/default.nix
new file mode 100644
index 000000000000..5051809f58c6
--- /dev/null
+++ b/pkgs/applications/misc/obfuscate/default.nix
@@ -0,0 +1,71 @@
+{ stdenv
+, lib
+, fetchFromGitLab
+, meson
+, ninja
+, wrapGAppsHook
+, pkg-config
+, gtk4
+, glib
+, gdk-pixbuf
+, rustPlatform
+, desktop-file-utils
+, appstream-glib
+, python3
+, librsvg
+, libadwaita
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "obfuscate";
+  version = "0.0.4"; # latest tag v0.0.2 is broken
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "World";
+    repo = "obfuscate";
+    rev = "dbbb44037b10b223e95e85d6025c2f8337b868fd";
+    hash = "sha256-P8Y2Eizn1BMZXuFjGMXF/3oAUzI8ZNTrnbLyU+V6uk4=";
+  };
+
+  cargoHash = "sha256-eKXVN3PHgeLeG4qxh30VhyMX0FMOO/ZlZ8trUGIs2sc=";
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    glib
+    gtk4
+    gdk-pixbuf
+    wrapGAppsHook
+    pkg-config
+    desktop-file-utils
+    appstream-glib
+    python3
+  ];
+
+  buildInputs = [
+    gtk4
+    glib
+    librsvg
+    gdk-pixbuf
+    libadwaita
+  ];
+
+  buildPhase = ''
+    patchShebangs build-aux/meson_post_install.py
+    mesonConfigurePhase
+    ninjaBuildPhase
+  '';
+
+  installPhase = ''
+    ninjaInstallPhase
+  '';
+
+  meta = with lib; {
+    description = "Censor private information";
+    homepage = "https://gitlab.gnome.org/World/obfuscate";
+    license = licenses.gpl3Plus;
+    maintainers = [ maintainers.mkg20001 ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eabb434a3299..8d82f3e9cf89 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25515,6 +25515,8 @@ with pkgs;
 
   lollypop = callPackage ../applications/audio/lollypop { };
 
+  obfuscate = callPackage ../applications/misc/obfuscate { };
+
   losslessaudiochecker = callPackage ../applications/audio/losslessaudiochecker { };
 
   m32edit = callPackage ../applications/audio/midas/m32edit.nix {};
