From: "Matt Votava" <mvnetbiz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] swaync: init at 0.3
Date: Sat, 22 Jan 2022 10:24:03 +0000
Message-ID: <156153.patch.79a0a0173da2@nixpkgs.nixlore.dev>
In-Reply-To: <156153@nixpkgs.nixlore.dev>
References: <156153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156153/commits/79a0a0173da2c547dc7708d103463f211cf8f044
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/wayland/swaync/default.nix | 58 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/tools/wayland/swaync/default.nix

diff --git a/pkgs/tools/wayland/swaync/default.nix b/pkgs/tools/wayland/swaync/default.nix
new file mode 100644
index 000000000000..e05659681f8f
--- /dev/null
+++ b/pkgs/tools/wayland/swaync/default.nix
@@ -0,0 +1,58 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, meson
+, ninja
+, pkg-config
+, gobject-introspection
+, gtk-layer-shell
+, gtk3
+, json-glib
+, libgee
+, libhandy
+, vala
+, wrapGAppsHook
+}:
+
+stdenv.mkDerivation rec {
+  pname = "swaync";
+  version = "0.3";
+
+  src = fetchFromGitHub {
+    owner = "ErikReider";
+    repo = "SwayNotificationCenter";
+    rev = "v${version}";
+    hash = "sha256-gXo/V2FHkHZBRmaimqJCzi0BqS4tP9IniIlubBmK5u0=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    gobject-introspection
+    vala
+    wrapGAppsHook
+  ];
+
+  buildInputs = [
+    gtk-layer-shell
+    gtk3
+    json-glib
+    libgee
+    libhandy
+  ];
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix XDG_CONFIG_DIRS : "$out/etc/xdg"
+    )
+  '';
+
+  meta = with lib; {
+    description = "A simple notification daemon with a GTK gui for notifications and the control center";
+    homepage = "https://github.com/ErikReider/SwayNotificationCenter";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ mvnetbiz ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9c387d041fdf..95079dfd6b55 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2593,6 +2593,8 @@ with pkgs;
 
   swaycwd = callPackage ../tools/wayland/swaycwd { };
 
+  swaync = callPackage ../tools/wayland/swaync { };
+
   swayr = callPackage ../tools/wayland/swayr { };
 
   wayland-utils = callPackage ../tools/wayland/wayland-utils { };
