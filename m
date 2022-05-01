From: "zendo" <linzway@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] newaita-icon-theme: init at unstable-2021-07-22
Date: Sun, 01 May 2022 13:35:13 +0000
Message-ID: <171137.patch.8d96c214e4e6@nixpkgs.nixlore.dev>
In-Reply-To: <171137@nixpkgs.nixlore.dev>
References: <171137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171137/commits/8d96c214e4e605db9a16cab593a85a0657c13ece
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../data/icons/newaita-icon-theme/default.nix | 35 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/data/icons/newaita-icon-theme/default.nix

diff --git a/pkgs/data/icons/newaita-icon-theme/default.nix b/pkgs/data/icons/newaita-icon-theme/default.nix
new file mode 100644
index 000000000000..1d933a99e2b0
--- /dev/null
+++ b/pkgs/data/icons/newaita-icon-theme/default.nix
@@ -0,0 +1,35 @@
+{ lib, stdenv, fetchFromGitHub, gtk3, gnome-icon-theme, hicolor-icon-theme }:
+
+stdenv.mkDerivation {
+  pname = "newaita-icon-theme";
+  version = "unstable-2021-07-22";
+
+  src = fetchFromGitHub {
+    owner = "cbrnix";
+    repo = "Newaita";
+    rev = "c2b596b097a83be23833dc7bc40b5d07a63315e3";
+    sha256 = "sha256-tqtjUy8RjvOu0NaK+iE0R1g7/eqCpmhbdxuNGd/YfSI=";
+  };
+
+  nativeBuildInputs = [ gtk3 ];
+
+  propagatedBuildInputs = [ gnome-icon-theme hicolor-icon-theme ];
+
+  dontDropIconThemeCache = true;
+
+  installPhase = ''
+    mkdir -p $out/share/icons
+    mv Newaita* $out/share/icons
+    for theme in $out/share/icons/*; do
+      gtk-update-icon-cache $theme
+    done
+  '';
+
+  meta = with lib; {
+    description = "A icon theme combining old style and color of material design";
+    homepage = "https://github.com/cbrnix/Newaita";
+    license = licenses.cc-by-nc-sa-30;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ zendo ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e665d0bdc23d..7264e583be6c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24519,6 +24519,8 @@ with pkgs;
 
   netease-cloud-music-gtk = callPackage ../applications/audio/netease-cloud-music-gtk { };
 
+  newaita-icon-theme = callPackage ../data/icons/newaita-icon-theme { };
+
   nordic = callPackage ../data/themes/nordic { };
 
   nordzy-cursor-theme = callPackage ../data/icons/nordzy-cursor-theme { };
