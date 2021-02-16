From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] wob: rename from tools/misc to tools/wayland
Date: Tue, 16 Feb 2021 15:38:54 +0000
Message-ID: <113319.patch.c0cec33cbad3@nixpkgs.nixlore.dev>
In-Reply-To: <113319@nixpkgs.nixlore.dev>
References: <113319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113319/commits/c0cec33cbad387945c38ce28c8e49d473df17cb3
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/wob/default.nix    | 35 -------------------------
 pkgs/tools/wayland/wob/default.nix | 42 ++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  4 +--
 3 files changed, 44 insertions(+), 37 deletions(-)
 delete mode 100644 pkgs/tools/misc/wob/default.nix
 create mode 100644 pkgs/tools/wayland/wob/default.nix

diff --git a/pkgs/tools/misc/wob/default.nix b/pkgs/tools/misc/wob/default.nix
deleted file mode 100644
index e0622e5416aa..000000000000
--- a/pkgs/tools/misc/wob/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ lib, stdenv, fetchFromGitHub
-, meson, ninja, pkg-config, scdoc, wayland # wayland-scanner
-, wayland-protocols, libseccomp
-}:
-
-stdenv.mkDerivation rec {
-  pname = "wob";
-  version = "0.11";
-
-  src = fetchFromGitHub {
-    owner = "francma";
-    repo = pname;
-    rev = version;
-    sha256 = "13mx6nzab6msp57s9mv9ambz53a4zkafms9v97xv5zvd6xarnrya";
-  };
-
-  nativeBuildInputs = [ meson ninja pkg-config scdoc wayland ];
-  buildInputs = [ wayland-protocols ]
-    ++ lib.optional stdenv.isLinux libseccomp;
-
-  mesonFlags = lib.optional stdenv.isLinux "-Dseccomp=enabled";
-
-  meta = with lib; {
-    description = "A lightweight overlay bar for Wayland";
-    longDescription = ''
-      A lightweight overlay volume/backlight/progress/anything bar for Wayland,
-      inspired by xob.
-    '';
-    inherit (src.meta) homepage;
-    changelog = "https://github.com/francma/wob/releases/tag/${version}";
-    license = licenses.isc;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ primeos ];
-  };
-}
diff --git a/pkgs/tools/wayland/wob/default.nix b/pkgs/tools/wayland/wob/default.nix
new file mode 100644
index 000000000000..3567ed6eea41
--- /dev/null
+++ b/pkgs/tools/wayland/wob/default.nix
@@ -0,0 +1,42 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, meson
+, ninja
+, pkg-config
+, scdoc
+, libseccomp
+, wayland # wayland-scanner
+, wayland-protocols
+}:
+
+stdenv.mkDerivation rec {
+  pname = "wob";
+  version = "0.11";
+
+  src = fetchFromGitHub {
+    owner = "francma";
+    repo = pname;
+    rev = version;
+    sha256 = "13mx6nzab6msp57s9mv9ambz53a4zkafms9v97xv5zvd6xarnrya";
+  };
+
+  nativeBuildInputs = [ meson ninja pkg-config scdoc wayland ];
+  buildInputs = [ wayland-protocols ]
+    ++ lib.optional stdenv.isLinux libseccomp;
+
+  mesonFlags = lib.optional stdenv.isLinux "-Dseccomp=enabled";
+
+  meta = with lib; {
+    inherit (src.meta) homepage;
+    description = "A lightweight overlay bar for Wayland";
+    longDescription = ''
+      A lightweight overlay volume/backlight/progress/anything bar for Wayland,
+      inspired by xob.
+    '';
+    changelog = "https://github.com/francma/wob/releases/tag/${version}";
+    license = licenses.isc;
+    maintainers = with maintainers; [ primeos ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a0d0df6f9537..649825cbb7aa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1976,6 +1976,8 @@ in
 
   wlr-randr = callPackage ../tools/wayland/wlr-randr { };
 
+  wob = callPackage ../tools/wayland/wob { };
+
   clipster = callPackage ../tools/misc/clipster { };
 
   contrast = callPackage ../applications/accessibility/contrast { };
@@ -3864,8 +3866,6 @@ in
 
   wlsunset = callPackage ../tools/wayland/wlsunset { };
 
-  wob = callPackage ../tools/misc/wob { };
-
   wtype = callPackage ../tools/wayland/wtype { };
 
   wrangler = callPackage ../development/tools/wrangler { };
