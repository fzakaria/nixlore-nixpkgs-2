From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] wlr-randr: rename from tools/misc to tools/wayland
Date: Tue, 16 Feb 2021 15:38:53 +0000
Message-ID: <113319.patch.34688a7fb0f0@nixpkgs.nixlore.dev>
In-Reply-To: <113319@nixpkgs.nixlore.dev>
References: <113319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113319/commits/34688a7fb0f0b0f7799ffc3b8ff0b8f2cc1e1fdf
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/wlr-randr/default.nix    | 23 -----------------
 pkgs/tools/wayland/wlr-randr/default.nix | 32 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  4 +--
 3 files changed, 34 insertions(+), 25 deletions(-)
 delete mode 100644 pkgs/tools/misc/wlr-randr/default.nix
 create mode 100644 pkgs/tools/wayland/wlr-randr/default.nix

diff --git a/pkgs/tools/misc/wlr-randr/default.nix b/pkgs/tools/misc/wlr-randr/default.nix
deleted file mode 100644
index b635316bf777..000000000000
--- a/pkgs/tools/misc/wlr-randr/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, meson, ninja, cmake, pkg-config, wayland }:
-
-stdenv.mkDerivation rec {
-  pname = "wlr-randr";
-  version = "0.2.0";
-
-  src = fetchFromGitHub {
-    owner = "emersion";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-JeSxFXSFxcTwJz9EaLb18wtD4ZIT+ATeYM5OyDTJhDQ=";
-  };
-
-  nativeBuildInputs = [ meson ninja cmake pkg-config ];
-  buildInputs = [ wayland ];
-
-  meta = with lib; {
-    license = licenses.mit;
-    description = "An xrandr clone for wlroots compositors";
-    homepage = "https://github.com/emersion/wlr-randr";
-    maintainers = with maintainers; [ ma27 ];
-  };
-}
diff --git a/pkgs/tools/wayland/wlr-randr/default.nix b/pkgs/tools/wayland/wlr-randr/default.nix
new file mode 100644
index 000000000000..9788878a3d55
--- /dev/null
+++ b/pkgs/tools/wayland/wlr-randr/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, meson
+, ninja
+, cmake
+, pkg-config
+, wayland
+}:
+
+stdenv.mkDerivation rec {
+  pname = "wlr-randr";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "emersion";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-JeSxFXSFxcTwJz9EaLb18wtD4ZIT+ATeYM5OyDTJhDQ=";
+  };
+
+  nativeBuildInputs = [ meson ninja cmake pkg-config ];
+  buildInputs = [ wayland ];
+
+  meta = with lib; {
+    description = "An xrandr clone for wlroots compositors";
+    homepage = "https://github.com/emersion/wlr-randr";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ma27 ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b30769eb21b9..a0d0df6f9537 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1974,6 +1974,8 @@ in
 
   wl-clipboard = callPackage ../tools/wayland/wl-clipboard { };
 
+  wlr-randr = callPackage ../tools/wayland/wlr-randr { };
+
   clipster = callPackage ../tools/misc/clipster { };
 
   contrast = callPackage ../applications/accessibility/contrast { };
@@ -22818,8 +22820,6 @@ in
 
   super-productivity = callPackage ../applications/networking/super-productivity { };
 
-  wlr-randr = callPackage ../tools/misc/wlr-randr { };
-
   wlroots = callPackage ../development/libraries/wlroots { };
 
   sway-unwrapped = callPackage ../applications/window-managers/sway { };
