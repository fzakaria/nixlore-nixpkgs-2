From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] labwc: migrate to by-name
Date: Sat, 23 Sep 2023 19:58:29 +0000
Message-ID: <256959.patch.d7da03270464@nixpkgs.nixlore.dev>
In-Reply-To: <256959@nixpkgs.nixlore.dev>
References: <256959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256959/commits/d7da032704648dcf603baacefc6ee67464e0161e
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/labwc/default.nix         | 73 -------------------
 pkgs/by-name/la/labwc/package.nix             | 73 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 74 insertions(+), 74 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/labwc/default.nix
 create mode 100644 pkgs/by-name/la/labwc/package.nix

diff --git a/pkgs/applications/window-managers/labwc/default.nix b/pkgs/applications/window-managers/labwc/default.nix
deleted file mode 100644
index 07a1e1d54c35..000000000000
--- a/pkgs/applications/window-managers/labwc/default.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cairo
-, glib
-, libdrm
-, libinput
-, libxcb
-, libxkbcommon
-, libxml2
-, gettext
-, meson
-, ninja
-, pango
-, pkg-config
-, scdoc
-, wayland-scanner
-, wayland
-, wayland-protocols
-, wlroots
-, xcbutilwm
-, xwayland
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "labwc";
-  version = "0.6.4";
-
-  src = fetchFromGitHub {
-    owner = "labwc";
-    repo = "labwc";
-    rev = finalAttrs.version;
-    hash = "sha256-8FMC0tq5Gp5qDPUmoJTCrHEergDMUbiTco17jPTJUgE=";
-  };
-
-  nativeBuildInputs = [
-    gettext
-    meson
-    ninja
-    pkg-config
-    scdoc
-    wayland-scanner
-  ];
-
-  buildInputs = [
-    cairo
-    glib
-    libdrm
-    libinput
-    libxcb
-    libxkbcommon
-    libxml2
-    pango
-    wayland
-    wayland-protocols
-    wlroots
-    xcbutilwm
-    xwayland
-  ];
-
-  mesonFlags = [
-    (lib.mesonEnable "xwayland" true)
-  ];
-
-  meta = with lib; {
-    homepage = "https://github.com/labwc/labwc";
-    description = "A Wayland stacking compositor, similar to Openbox";
-    changelog = "https://raw.githubusercontent.com/labwc/labwc/${finalAttrs.version}/NEWS.md";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ AndersonTorres ];
-    inherit (wayland.meta) platforms;
-  };
-})
diff --git a/pkgs/by-name/la/labwc/package.nix b/pkgs/by-name/la/labwc/package.nix
new file mode 100644
index 000000000000..07a1e1d54c35
--- /dev/null
+++ b/pkgs/by-name/la/labwc/package.nix
@@ -0,0 +1,73 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cairo
+, glib
+, libdrm
+, libinput
+, libxcb
+, libxkbcommon
+, libxml2
+, gettext
+, meson
+, ninja
+, pango
+, pkg-config
+, scdoc
+, wayland-scanner
+, wayland
+, wayland-protocols
+, wlroots
+, xcbutilwm
+, xwayland
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "labwc";
+  version = "0.6.4";
+
+  src = fetchFromGitHub {
+    owner = "labwc";
+    repo = "labwc";
+    rev = finalAttrs.version;
+    hash = "sha256-8FMC0tq5Gp5qDPUmoJTCrHEergDMUbiTco17jPTJUgE=";
+  };
+
+  nativeBuildInputs = [
+    gettext
+    meson
+    ninja
+    pkg-config
+    scdoc
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    cairo
+    glib
+    libdrm
+    libinput
+    libxcb
+    libxkbcommon
+    libxml2
+    pango
+    wayland
+    wayland-protocols
+    wlroots
+    xcbutilwm
+    xwayland
+  ];
+
+  mesonFlags = [
+    (lib.mesonEnable "xwayland" true)
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/labwc/labwc";
+    description = "A Wayland stacking compositor, similar to Openbox";
+    changelog = "https://raw.githubusercontent.com/labwc/labwc/${finalAttrs.version}/NEWS.md";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ AndersonTorres ];
+    inherit (wayland.meta) platforms;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 55a35a80e463..25b91893e5b4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33512,7 +33512,7 @@ with pkgs;
 
   lame = callPackage ../development/libraries/lame { };
 
-  labwc = callPackage ../applications/window-managers/labwc {
+  labwc = callPackage ../by-name/la/labwc/package.nix {
     wlroots = wlroots_0_16;
   };
 
