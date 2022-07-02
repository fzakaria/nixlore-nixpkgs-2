From: "ranfdev" <ranfdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geopard: init at 1.2.0
Date: Sat, 02 Jul 2022 09:02:26 +0000
Message-ID: <179881.patch.9f63a184fead@nixpkgs.nixlore.dev>
In-Reply-To: <179881@nixpkgs.nixlore.dev>
References: <179881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179881/commits/9f63a184feadf1f5db94682bd05dc18f3a0b9d46
X-GitHub-Login: ranfdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/geopard/default.nix   | 72 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/applications/networking/browsers/geopard/default.nix

diff --git a/pkgs/applications/networking/browsers/geopard/default.nix b/pkgs/applications/networking/browsers/geopard/default.nix
new file mode 100644
index 000000000000..4dbc9f28d2d8
--- /dev/null
+++ b/pkgs/applications/networking/browsers/geopard/default.nix
@@ -0,0 +1,72 @@
+{ stdenv
+, glib
+, gtk4
+, libadwaita
+, pango
+, rustPlatform
+, openssl
+, pkg-config
+, lib
+, wrapGAppsHook4
+, meson
+, ninja
+, desktop-file-utils
+, blueprint-compiler
+, appstream-glib
+, fetchFromGitHub
+}:
+
+stdenv.mkDerivation rec {
+  pname = "geopard";
+  version = "1.2.0";
+
+  cargoDeps = rustPlatform.importCargoLock {
+    lockFile = "${src}/Cargo.lock";
+    outputHashes = {
+      "cairo-rs-0.16.0" = "sha256-Y0qRUliZRuEYvLje2ld75BDgSM7lHOnWITyuI/RoxwI=";
+      "gdk4-0.5.0" = "sha256-cRZS8csxpPZm6yxyb6MYiGO7rdw207E4w4uiuJqJoaU=";
+      "gio-0.16.0" = "sha256-wENBSDGVUQIa6CK4d5oZ9ih0h1SY1CKWBKVtVcxsXP0=";
+      "libadwaita-0.2.0" = "sha256-+ATfy8QIgpoifSCrcqdoub1ust3pEdU3skjOPfIaDQc=";
+    };
+  };
+
+  src = fetchFromGitHub {
+    owner = "ranfdev";
+    repo = "geopard";
+    rev = "v${version}";
+    sha256 = "sha256-XFuCWe7XugE07k0YnZBCaBfdohx2JTl5NFc6uI9gwcQ=";
+  };
+
+  nativeBuildInputs = [
+    openssl
+    glib # for glib-compile-schemas
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook4
+    blueprint-compiler
+    desktop-file-utils
+    appstream-glib
+    blueprint-compiler
+    rustPlatform.rust.cargo
+    rustPlatform.cargoSetupHook
+    rustPlatform.rust.rustc
+  ];
+
+  buildInputs = [
+    meson
+    ninja
+    desktop-file-utils
+    glib
+    gtk4
+    libadwaita
+    openssl
+  ];
+  meta = with lib; {
+    homepage = "https://github.com/ranfdev/Geopard";
+    description = "Colorful, adaptive gemini browser";
+    maintainers = with maintainers; [ ranfdev ];
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 432f56dd83c8..3c3dc803ddd2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6381,6 +6381,8 @@ with pkgs;
   genmap = callPackage ../applications/science/biology/genmap { };
 
   geonkick = callPackage ../applications/audio/geonkick {};
+    
+  geopard = callPackage ../applications/networking/browsers/geopard {};
 
   gerrit = callPackage ../applications/version-management/gerrit { };
 
