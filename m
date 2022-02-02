From: "Nicolas Berbiche" <nicolas@normie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wapanel: init at 1.1.0
Date: Wed, 02 Feb 2022 23:01:46 +0000
Message-ID: <157911.patch.34904d745e54@nixpkgs.nixlore.dev>
In-Reply-To: <157911@nixpkgs.nixlore.dev>
References: <157911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157911/commits/34904d745e54a164ccc072a39f19cda084e72f7a
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/wapanel/default.nix | 42 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/applications/misc/wapanel/default.nix

diff --git a/pkgs/applications/misc/wapanel/default.nix b/pkgs/applications/misc/wapanel/default.nix
new file mode 100644
index 000000000000..6804d4c11ca1
--- /dev/null
+++ b/pkgs/applications/misc/wapanel/default.nix
@@ -0,0 +1,42 @@
+{ lib, stdenv, fetchFromGitHub
+, meson, ninja, pkg-config
+, gtk3, glib, gtk-layer-shell, gdk-pixbuf, librsvg
+, wayland, wayland-protocols, wayland-scanner
+, libpulseaudio, xdg-utils
+, wrapGAppsHook
+}:
+
+stdenv.mkDerivation rec {
+  pname = "wapanel";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "Firstbober";
+    repo = "wapanel";
+    rev = version;
+    hash = "sha256-sqVH/XXFIEdB3b19eHj0gqN/hjEltxKisT/UAdMmmXA=";
+    fetchSubmodules = true;
+  };
+
+  # Change to `true` once ToruNiina/toml11 is packaged
+  # and remove `fetchSubmodules` in the `fetchFromGitHub` call above
+  mesonFlags = [ "-Dsystem_toml11=false" ];
+
+  nativeBuildInputs = [ meson ninja pkg-config wayland-protocols wayland-scanner wrapGAppsHook ];
+
+  buildInputs = [ gdk-pixbuf glib.dev gtk-layer-shell gtk3 libpulseaudio librsvg wayland xdg-utils ];
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    "$out"/bin/wapanel --help >/dev/null
+  '';
+
+  meta = with lib; {
+    description = "Desktop-dedicated wayland bar for wayfire and other wlroots based compositors";
+    maintainers = with maintainers; [ berbiche ];
+    platforms = platforms.unix;
+    homepage = "https://github.com/Firstbober/wapanel";
+    license = licenses.mit;
+    mainProgram = "wapanel";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5b01549f20b2..b017be8aa8b7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26191,6 +26191,8 @@ with pkgs;
 
   rootbar = callPackage ../applications/misc/rootbar {};
 
+  wapanel = callPackage ../applications/misc/wapanel { };
+
   waybar = callPackage ../applications/misc/waybar {};
 
   wbg = callPackage ../applications/misc/wbg { };
