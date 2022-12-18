From: "Tom Hubrecht" <tom@hubrecht.ovh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emblem: init at 1.1.0
Date: Sun, 18 Dec 2022 20:18:11 +0000
Message-ID: <206752.patch.074021d95813@nixpkgs.nixlore.dev>
In-Reply-To: <206752@nixpkgs.nixlore.dev>
References: <206752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206752/commits/074021d95813c53db531f35d1550d843cd9335e6
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/emblem/default.nix | 66 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/applications/graphics/emblem/default.nix

diff --git a/pkgs/applications/graphics/emblem/default.nix b/pkgs/applications/graphics/emblem/default.nix
new file mode 100644
index 000000000000..3e4fd467895f
--- /dev/null
+++ b/pkgs/applications/graphics/emblem/default.nix
@@ -0,0 +1,66 @@
+{ lib
+, stdenv
+, fetchFromGitLab
+, meson
+, pkg-config
+, ninja
+, rustPlatform
+, glib
+, pango
+, gdk-pixbuf
+, graphene
+, gtk4
+, libadwaita
+, libxml2
+, wrapGAppsHook4
+, appstream-glib
+, desktop-file-utils
+}:
+
+stdenv.mkDerivation rec {
+  pname = "emblem";
+  version = "1.1.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "World/design";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-kNPV1SHkNTBXbMzDJGuDbaGz1WkBqMpVgZKjsh7ejmo=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoTarball {
+    inherit src;
+    hash = "sha256-fjuSRdcSpbEMcjCHJ2Ucfrjz1pxkhYwhVHQpiZmxzxs=";
+  };
+
+  nativeBuildInputs = (with rustPlatform; [
+    cargoSetupHook
+    rust.cargo
+    rust.rustc
+  ]) ++ [
+    meson
+    pkg-config
+    desktop-file-utils
+    ninja
+    appstream-glib
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    glib
+    pango
+    gdk-pixbuf
+    graphene
+    gtk4
+    libadwaita
+    libxml2
+  ];
+
+  meta = with lib; {
+    description = "Generate project avatars.";
+    homepage = "https://gitlab.gnome.org/World/design/emblem";
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 780477ad777b..650b0e1f2270 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3016,6 +3016,8 @@ with pkgs;
 
   elvish = callPackage ../shells/elvish { };
 
+  emblem = callPackage ../applications/graphics/emblem { };
+
   emplace = callPackage ../tools/package-management/emplace { };
 
   enchive = callPackage ../tools/security/enchive { };
