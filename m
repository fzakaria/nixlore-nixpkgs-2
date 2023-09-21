From: "Zane van Iperen" <zane@zanevaniperen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] supersonic: init at 0.5.2
Date: Thu, 21 Sep 2023 09:54:16 +0000
Message-ID: <256466.patch.9d8fef94c86a@nixpkgs.nixlore.dev>
In-Reply-To: <256466@nixpkgs.nixlore.dev>
References: <256466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256466/commits/9d8fef94c86a1bd864eae834fbd447479da9141f
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/audio/supersonic/default.nix | 66 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/applications/audio/supersonic/default.nix

diff --git a/pkgs/applications/audio/supersonic/default.nix b/pkgs/applications/audio/supersonic/default.nix
new file mode 100644
index 000000000000..3c292ac5395d
--- /dev/null
+++ b/pkgs/applications/audio/supersonic/default.nix
@@ -0,0 +1,66 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, makeDesktopItem
+, copyDesktopItems
+, pkg-config
+, xorg
+, libglvnd
+, mpv
+, glfw3
+}:
+
+buildGoModule rec {
+  pname = "supersonic";
+  version = "0.5.2";
+
+  src = fetchFromGitHub {
+    owner = "dweymouth";
+    repo = "supersonic";
+    rev = "v${version}";
+    hash = "sha256-4SLAUqLMoUxTSi4I/QeHqudO62Gmhpm1XbCGf+3rPlc=";
+  };
+
+  vendorHash = "sha256-6Yp5OoybFpoBuIKodbwnyX3crLCl8hJ2r4plzo0plsY=";
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    pkg-config
+  ];
+
+  buildInputs = [
+    libglvnd
+    mpv
+    xorg.libXxf86vm
+  ] ++ glfw3.buildInputs;
+
+  postInstall = ''
+    mkdir -p $out/share/icons/hicolor/{128x128,256x256,512x512}/apps
+
+    for i in 128 256 512; do
+      install -D $src/res/appicon-$i.png $out/share/icons/hicolor/''${i}x''${i}/apps/${meta.mainProgram}.png
+    done
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = meta.mainProgram;
+      exec = meta.mainProgram;
+      icon = meta.mainProgram;
+      desktopName = "Supersonic";
+      genericName = "Subsonic Client";
+      comment = meta.description;
+      type = "Application";
+      categories = [ "Audio" "AudioVideo" ];
+    })
+  ];
+
+  meta = with lib; {
+    mainProgram = "supersonic";
+    description = "A lightweight cross-platform desktop client for Subsonic music servers";
+    homepage = "https://github.com/dweymouth/supersonic";
+    platforms = platforms.linux;
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ zane ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 33d96d0b5248..2d5421699333 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1964,6 +1964,8 @@ with pkgs;
 
   supermin = callPackage ../tools/virtualization/supermin { };
 
+  supersonic = callPackage ../applications/audio/supersonic { };
+
   sx-go = callPackage ../tools/security/sx-go { };
 
   systeroid = callPackage ../tools/system/systeroid { };
