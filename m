From: "ppenguin" <hieronymusv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enkei: init @ v0.9.3
Date: Sat, 20 May 2023 20:55:47 +0000
Message-ID: <233095.patch.9ac332b39f66@nixpkgs.nixlore.dev>
In-Reply-To: <233095@nixpkgs.nixlore.dev>
References: <233095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233095/commits/9ac332b39f66ec98f23282c2b080ab124187e8f8
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/by-name/en/enkei/package.nix

Co-authored-by: Arne Keller <2012gdwu+github@posteo.de>

Update pkgs/by-name/en/enkei/package.nix

Co-authored-by: Arne Keller <2012gdwu+github@posteo.de>

enkei: init @ v0.9.3

Cleanup / remove top-level attr (since using pkgs/by-name)

nixfmt
---
 pkgs/by-name/en/enkei/package.nix | 49 +++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/en/enkei/package.nix

diff --git a/pkgs/by-name/en/enkei/package.nix b/pkgs/by-name/en/enkei/package.nix
new file mode 100644
index 000000000000..e2abf1870afe
--- /dev/null
+++ b/pkgs/by-name/en/enkei/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  glib,
+  cairo,
+  wayland,
+  libGL,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "enkei";
+  version = "0.9.3";
+
+  src = fetchFromGitHub {
+    owner = "fia0";
+    repo = "enkei";
+    rev = "v${version}";
+    sha256 = "sha256-COU2JtiJcPRA3Jno0qLEIVgimYBWfn5Pgc1OMImsJtI=";
+  };
+
+  cargoHash = "sha256-nf9JM5FfXBNEKzZrfu3jphupL9PdoQLVpqGoZ/X9p5E=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    wayland
+    libGL
+    glib
+    cairo
+  ];
+
+  doCheck = false; # no tests
+
+  meta = with lib; {
+    description = "Wallpaper daemon and control tool for Wayland";
+    longDescription = ''
+      Created to allow displaying dynamic wallpapers based on the specification format used for example in the `Gnome` desktop environment.
+      It is designed to offer a _smooth_ transition between wallpapers and gradual change over long and short periods of time.
+      For a fast handling `enkei` uses `OpenGL` to render images and blending them for transitions.
+    '';
+    homepage = "https://github.com/jwuensche/enkei";
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ ppenguin ];
+  };
+}
