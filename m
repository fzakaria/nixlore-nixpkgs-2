From: =?utf-8?q?Stanislav_Ochotnick=C3=BD?= <stanislav@ochotnicky.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] supersonic: init at 0.5.2
Date: Sat, 02 Sep 2023 19:25:49 +0000
Message-ID: <252989.patch.6e74f0d8fd48@nixpkgs.nixlore.dev>
In-Reply-To: <252989@nixpkgs.nixlore.dev>
References: <252989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252989/commits/6e74f0d8fd489df65c40c9a79d0fdd74891c0ae4
X-GitHub-Login: sochotnicky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/audio/supersonic/default.nix | 62 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  5 ++
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/applications/audio/supersonic/default.nix

diff --git a/pkgs/applications/audio/supersonic/default.nix b/pkgs/applications/audio/supersonic/default.nix
new file mode 100644
index 0000000000000..bd5e94f07d5e8
--- /dev/null
+++ b/pkgs/applications/audio/supersonic/default.nix
@@ -0,0 +1,62 @@
+{ lib, pkgs, buildGoModule, fetchFromGitHub, makeDesktopItem, xorg
+, forceWayland ? false }:
+
+buildGoModule rec {
+  pname = "supersonic" + lib.optionalString forceWayland "-wayland";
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
+  nativeBuildInputs = with pkgs; [ pkg-config copyDesktopItems ];
+
+  # go-glfw doesn't support both X11 and Wayland in single build
+  tags = "" + lib.optionalString forceWayland "wayland";
+
+  buildInputs = with pkgs;
+    [ mpv glfw libglvnd ] ++ (with xorg; [
+      libXi
+      libXxf86vm
+      libX11
+      libXcursor
+      libXrandr
+      libXinerama
+      xinput
+    ]) ++ lib.optionals forceWayland [ wayland wayland-protocols libxkbcommon ];
+
+  postInstall = ''
+    for dimension in 128 256 512;do
+        dimensions=''${dimension}x''${dimension}
+        mkdir -p $out/share/icons/hicolor/$dimensions/apps
+        cp res/appicon-$dimension.png $out/share/icons/hicolor/$dimensions/apps/${pname}.png
+    done
+  '' + lib.optionalString forceWayland ''
+    mv $out/bin/supersonic $out/bin/${pname}
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = pname;
+      exec = pname;
+      icon = pname;
+      desktopName = "Supersonic" + lib.optionalString forceWayland " (Wayland)";
+      comment = meta.description;
+      categories = [ "Audio" "AudioVideo" ];
+    })
+  ];
+
+  meta = with lib; {
+    description =
+      "A lightweight cross-platform desktop client for Subsonic music servers";
+    homepage = "https://github.com/dweymouth/supersonic";
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux; # Technically MacOS should be supported though
+    maintainers = with maintainers; [ sochotnicky ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2df28b7db03e0..6b7adbd7104f5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35803,6 +35803,11 @@ with pkgs;
 
   sunvox = callPackage ../applications/audio/sunvox { };
 
+  supersonic = callPackage ../applications/audio/supersonic { };
+  supersonic-wayland = supersonic.override {
+    forceWayland = true;
+  };
+
   svkbd = callPackage ../applications/accessibility/svkbd { };
 
   swaglyrics = callPackage ../tools/misc/swaglyrics { };
