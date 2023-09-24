From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/18] waybox: migrate to by-name
Date: Sun, 24 Sep 2023 03:28:37 +0000
Message-ID: <257009.patch.a626d4b17bb3@nixpkgs.nixlore.dev>
In-Reply-To: <257009@nixpkgs.nixlore.dev>
References: <257009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257009/commits/a626d4b17bb305ac1692c860a0ff0bd34d0423d2
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/waybox/default.nix        | 65 -------------------
 pkgs/by-name/wa/waybox/package.nix            | 65 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 66 insertions(+), 66 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/waybox/default.nix
 create mode 100644 pkgs/by-name/wa/waybox/package.nix

diff --git a/pkgs/applications/window-managers/waybox/default.nix b/pkgs/applications/window-managers/waybox/default.nix
deleted file mode 100644
index 3274660b0752..000000000000
--- a/pkgs/applications/window-managers/waybox/default.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, libGL
-, libxkbcommon
-, libxml2
-, mesa
-, meson
-, ninja
-, pixman
-, pkg-config
-, udev
-, wayland
-, wayland-protocols
-, wayland-scanner
-, wlroots
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "waybox";
-  version = "0.2.0";
-
-  src = fetchFromGitHub {
-    owner = "wizbright";
-    repo = "waybox";
-    rev = finalAttrs.version;
-    hash = "sha256-G8dRa4hgev3x58uqp5To5OzF3zcPSuT3NL9MPnWf2M8=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    meson
-    ninja
-    pkg-config
-    wayland-scanner
-  ];
-
-  buildInputs = [
-    libGL
-    libxkbcommon
-    libxml2
-    mesa # for libEGL
-    pixman
-    udev
-    wayland
-    wayland-protocols
-    wlroots
-  ];
-
-  strictDeps = true;
-
-  dontUseCmakeConfigure = true;
-
-  passthru.providedSessions = [ "waybox" ];
-
-  meta = {
-    homepage = "https://github.com/wizbright/waybox";
-    description = "An openbox clone on Wayland";
-    license = lib.licenses.mit;
-    mainProgram = "waybox";
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-    inherit (wayland.meta) platforms;
-  };
-})
diff --git a/pkgs/by-name/wa/waybox/package.nix b/pkgs/by-name/wa/waybox/package.nix
new file mode 100644
index 000000000000..3274660b0752
--- /dev/null
+++ b/pkgs/by-name/wa/waybox/package.nix
@@ -0,0 +1,65 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, libGL
+, libxkbcommon
+, libxml2
+, mesa
+, meson
+, ninja
+, pixman
+, pkg-config
+, udev
+, wayland
+, wayland-protocols
+, wayland-scanner
+, wlroots
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "waybox";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "wizbright";
+    repo = "waybox";
+    rev = finalAttrs.version;
+    hash = "sha256-G8dRa4hgev3x58uqp5To5OzF3zcPSuT3NL9MPnWf2M8=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    meson
+    ninja
+    pkg-config
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    libGL
+    libxkbcommon
+    libxml2
+    mesa # for libEGL
+    pixman
+    udev
+    wayland
+    wayland-protocols
+    wlroots
+  ];
+
+  strictDeps = true;
+
+  dontUseCmakeConfigure = true;
+
+  passthru.providedSessions = [ "waybox" ];
+
+  meta = {
+    homepage = "https://github.com/wizbright/waybox";
+    description = "An openbox clone on Wayland";
+    license = lib.licenses.mit;
+    mainProgram = "waybox";
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    inherit (wayland.meta) platforms;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b5c26979a5ec..279633bdb88d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32954,7 +32954,7 @@ with pkgs;
 
   kitti3 = python3.pkgs.callPackage ../applications/window-managers/i3/kitti3.nix { };
 
-  waybox = callPackage ../applications/window-managers/waybox {
+  waybox = callPackage ../by-name/wa/waybox/package.nix {
     wlroots = wlroots_0_15;
   };
 
