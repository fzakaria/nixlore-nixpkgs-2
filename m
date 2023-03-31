From: "BKSalman" <salman.f.abuhaimed@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ytdlp-gui: init at 0.2.5
Date: Fri, 31 Mar 2023 23:07:31 +0000
Message-ID: <224140.patch.c972ea25686f@nixpkgs.nixlore.dev>
In-Reply-To: <224140@nixpkgs.nixlore.dev>
References: <224140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224140/commits/c972ea25686ff27b18ad2e0cac87feb5d7381e36
X-GitHub-Login: BKSalman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/ytdlp-gui/default.nix | 63 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/applications/misc/ytdlp-gui/default.nix

diff --git a/pkgs/applications/misc/ytdlp-gui/default.nix b/pkgs/applications/misc/ytdlp-gui/default.nix
new file mode 100644
index 000000000000..53a13228a878
--- /dev/null
+++ b/pkgs/applications/misc/ytdlp-gui/default.nix
@@ -0,0 +1,63 @@
+{ lib
+, fetchFromGitHub
+, rustPlatform
+, pkgs
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "ytdlp-gui";
+  version = "0.2.5";
+
+  src = fetchFromGitHub {
+    owner = "BKSalman";
+    repo = "ytdlp-gui";
+    rev = "v${version}";
+    sha256 = "sha256-BB2zM0EIPYkv5tMX6TCXVkLoz7HQCXVMOiEEwPJRAB0=";
+  };
+
+  cargoSha256 = "sha256-1jvCcHDfMbVxsNI1iBngx8uEUkENeM7sbzSL0DgpK+o=";
+
+  nativeBuildInputs = with pkgs; [
+    pkg-config
+    cmake
+    makeWrapper
+  ];
+
+  buildInputs = with pkgs; [
+    fontconfig
+
+    vulkan-headers
+    vulkan-loader
+    libGL
+
+    libxkbcommon
+    # WINIT_UNIX_BACKEND=wayland
+    wayland
+
+    # WINIT_UNIX_BACKEND=x11
+    xorg.libXcursor
+    xorg.libXrandr
+    xorg.libXi
+    xorg.libX11
+  ];
+
+  postInstall = ''
+    for _size in "16x16" "32x32" "48x48" "64x64" "128x128" "256x256"; do
+        install -Dm644 "$src/data/icons/$_size/apps/ytdlp-gui.png" "$out/share/icons/hicolor/$_size/apps/ytdlp-gui.png"
+    done
+    install -Dm644 "$src/data/applications/ytdlp-gui.desktop" -t "$out/share/applications/"
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/ytdlp-gui \
+      --prefix PATH : ${lib.makeBinPath [ pkgs.gnome.zenity pkgs.libsForQt5.kdialog]}\
+      --suffix LD_LIBRARY_PATH : ${pkgs.lib.makeLibraryPath buildInputs}
+  '';
+
+  meta = with lib; {
+    description = "A GUI for yt-dlp written in Rust";
+    homepage = "https://github.com/bksalman/ytdlp-gui/";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ bksalman ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d1c033822e8c..5c45b1c1d9f2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34892,6 +34892,8 @@ with pkgs;
 
   yt-dlp = with python3Packages; toPythonApplication yt-dlp;
 
+  ytdlp-gui = callPackage ../applications/misc/ytdlp-gui { };
+
   yt-dlp-light = with python3Packages; toPythonApplication yt-dlp-light;
 
   youtube-viewer = perlPackages.WWWYoutubeViewer;
