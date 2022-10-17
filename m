From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] hyprpaper: move to hyprwm/hyprpaper
Date: Mon, 17 Oct 2022 01:38:58 +0000
Message-ID: <196339.patch.432b07e22069@nixpkgs.nixlore.dev>
In-Reply-To: <196339@nixpkgs.nixlore.dev>
References: <196339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196339/commits/432b07e220698c5ae09511b62f9b65198e303622
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hyprwm/hyprpaper/default.nix              | 63 +++++++++++++++++++
 pkgs/tools/wayland/hyprpaper/default.nix      | 63 -------------------
 pkgs/top-level/all-packages.nix               |  4 +-
 3 files changed, 65 insertions(+), 65 deletions(-)
 create mode 100644 pkgs/applications/window-managers/hyprwm/hyprpaper/default.nix
 delete mode 100644 pkgs/tools/wayland/hyprpaper/default.nix

diff --git a/pkgs/applications/window-managers/hyprwm/hyprpaper/default.nix b/pkgs/applications/window-managers/hyprwm/hyprpaper/default.nix
new file mode 100644
index 000000000000..f7c28ff35d22
--- /dev/null
+++ b/pkgs/applications/window-managers/hyprwm/hyprpaper/default.nix
@@ -0,0 +1,63 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, libjpeg
+, mesa
+, pango
+, pkg-config
+, wayland
+, wayland-protocols
+, wayland-scanner
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hyprpaper";
+  version = "unstable-2022-09-30";
+
+  src = fetchFromGitHub {
+    owner = "hyprwm";
+    repo = "hyprpaper";
+    rev = "8f4c712950ad6a9bc7c7281c15a63f5fa06ba92b";
+    hash = "sha256-KojBifIOkJ2WmO/lRjQIgPgUnX5Eu10U4VDg+1MB2co=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    libjpeg
+    mesa
+    pango
+    wayland
+    wayland-protocols
+  ];
+
+  prePatch = ''
+    substituteInPlace src/main.cpp \
+      --replace GIT_COMMIT_HASH '"${finalAttrs.src.rev}"'
+  '';
+
+  preConfigure = ''
+    make protocols
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 ./hyprpaper -t $out/bin
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    inherit (finalAttrs.src.meta) homepage;
+    description = "A blazing fast wayland wallpaper utility";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ wozeparrot ];
+    inherit (wayland.meta) platforms;
+  };
+})
diff --git a/pkgs/tools/wayland/hyprpaper/default.nix b/pkgs/tools/wayland/hyprpaper/default.nix
deleted file mode 100644
index f7c28ff35d22..000000000000
--- a/pkgs/tools/wayland/hyprpaper/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, libjpeg
-, mesa
-, pango
-, pkg-config
-, wayland
-, wayland-protocols
-, wayland-scanner
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "hyprpaper";
-  version = "unstable-2022-09-30";
-
-  src = fetchFromGitHub {
-    owner = "hyprwm";
-    repo = "hyprpaper";
-    rev = "8f4c712950ad6a9bc7c7281c15a63f5fa06ba92b";
-    hash = "sha256-KojBifIOkJ2WmO/lRjQIgPgUnX5Eu10U4VDg+1MB2co=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    wayland-scanner
-  ];
-
-  buildInputs = [
-    libjpeg
-    mesa
-    pango
-    wayland
-    wayland-protocols
-  ];
-
-  prePatch = ''
-    substituteInPlace src/main.cpp \
-      --replace GIT_COMMIT_HASH '"${finalAttrs.src.rev}"'
-  '';
-
-  preConfigure = ''
-    make protocols
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm755 ./hyprpaper -t $out/bin
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    inherit (finalAttrs.src.meta) homepage;
-    description = "A blazing fast wayland wallpaper utility";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ wozeparrot ];
-    inherit (wayland.meta) platforms;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c25a15392a54..24d53efbd8e8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3478,8 +3478,6 @@ with pkgs;
 
   clipman = callPackage ../tools/wayland/clipman { };
 
-  hyprpaper = callPackage ../tools/wayland/hyprpaper { };
-
   kabeljau = callPackage ../games/kabeljau { };
 
   kanshi = callPackage ../tools/wayland/kanshi { };
@@ -4220,6 +4218,8 @@ with pkgs;
 
   hyprland = callPackage ../applications/window-managers/hyprwm/hyprland { };
 
+  hyprpaper = callPackage ../applications/window-managers/hyprwm/hyprpaper { };
+
   hysteria = callPackage ../tools/networking/hysteria {
     buildGoModule = buildGo119Module;
   };
