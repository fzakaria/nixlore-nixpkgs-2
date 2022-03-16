From: "mihnea" <mihn.stn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] decoder: init at 0.2.2
Date: Wed, 16 Mar 2022 04:15:55 +0000
Message-ID: <164356.patch.5cf6b079618f@nixpkgs.nixlore.dev>
In-Reply-To: <164356@nixpkgs.nixlore.dev>
References: <164356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164356/commits/5cf6b079618f5fb891bd3efe3e1f2b58d8716756
X-GitHub-Login: mihnea-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/graphics/decoder/default.nix | 82 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 84 insertions(+)
 create mode 100644 pkgs/applications/graphics/decoder/default.nix

diff --git a/pkgs/applications/graphics/decoder/default.nix b/pkgs/applications/graphics/decoder/default.nix
new file mode 100644
index 000000000000..08a16d109764
--- /dev/null
+++ b/pkgs/applications/graphics/decoder/default.nix
@@ -0,0 +1,82 @@
+{ lib
+, stdenv
+, fetchFromGitLab
+, pkg-config
+, meson
+, ninja
+, zbar
+, pipewire
+, clang
+, libclang
+, python37
+, desktop-file-utils
+, rustPlatform
+, glib
+, gtk4
+, gst_all_1
+, libadwaita
+, sqlite
+, wrapGAppsHook
+}:
+
+stdenv.mkDerivation rec {
+  pname = "decoder";
+  version = "0.2.2";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "World";
+    repo = "decoder";
+    rev = "${version}";
+    sha256 = "1d7ljyfxl5zkmcmp6rw42dsy2h07332gna7vs2px9fkwrgbzd843";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoTarball {
+    inherit src;
+    sha256 = "0qqp30s81jv3l479m3gsnb35200521pbah7mx1y6vzr9s8qdzcld";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    ninja
+    glib
+    zbar
+    pipewire
+    clang
+    libclang
+    python37
+    desktop-file-utils
+    wrapGAppsHook
+  ] ++ (with rustPlatform; [
+    cargoSetupHook
+    rust.cargo
+    rust.rustc
+  ]);
+
+  buildInputs = [
+    glib
+    gtk4
+    libadwaita
+    sqlite
+  ] ++ (with gst_all_1; [
+    gstreamer
+    gstreamermm
+    gst-plugins-bad
+  ]);
+
+  LIBCLANG_PATH = "${libclang.lib}/lib";
+
+  postPatch = ''
+    chmod +x build-aux/meson/postinstall.py # patchShebangs requires executable file
+    patchShebangs build-aux/meson/postinstall.py
+  '';
+
+  meta = with lib; {
+    description = "Scan and Generate QR Codes";
+    homepage = "https://apps.gnome.org/en/app/com.belmoussaoui.Decoder/";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ mihnea-s ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d5d828bf7d1f..6c7b35c61ec9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25290,6 +25290,8 @@ with pkgs;
 
   dragonfly-reverb = callPackage ../applications/audio/dragonfly-reverb { };
 
+  decoder = callPackage ../applications/graphics/decoder { };
+
   drawing = callPackage ../applications/graphics/drawing { };
 
   drawio = callPackage ../applications/graphics/drawio {};
