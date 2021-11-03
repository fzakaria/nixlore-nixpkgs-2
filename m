From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] pop-desktop-widget: init at unstable-2021-11-03
Date: Wed, 03 Nov 2021 10:30:58 +0000
Message-ID: <144411.patch.fe87d6180292@nixpkgs.nixlore.dev>
In-Reply-To: <144411@nixpkgs.nixlore.dev>
References: <144411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144411/commits/fe87d6180292bec8d09dea32da4130737cacd544
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome/core/pop-desktop-widget/default.nix | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/desktops/gnome/core/pop-desktop-widget/default.nix

diff --git a/pkgs/desktops/gnome/core/pop-desktop-widget/default.nix b/pkgs/desktops/gnome/core/pop-desktop-widget/default.nix
new file mode 100644
index 000000000000..b6d03022a0d6
--- /dev/null
+++ b/pkgs/desktops/gnome/core/pop-desktop-widget/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchFromGitHub, rustPlatform, lib, pkg-config, glib, gst_all_1, gtk3, libhandy }:
+
+stdenv.mkDerivation rec {
+  pname = "pop-desktop-widget";
+  version = "unstable-2021-11-03";
+
+  src = fetchFromGitHub {
+    owner = "pop-os";
+    repo = "desktop-widget";
+    rev = "1652fc89aa16dcf652422c4c3dfe1095e6286b7d";
+    sha256 = "sha256-QBQBtBSj+J87yAQhYMOrJTUCee3ebJhVc4Y/7EyBDes=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoTarball {
+    inherit src;
+    name = "${pname}-${version}";
+    hash = "sha256-/Sa/eImZZ+XeeCJueZOEhAmz0MA9yjW58jbFmXk4HL0=";
+  };
+
+  nativeBuildInputs = [ pkg-config glib rustPlatform.cargoSetupHook rustPlatform.rust.cargo ];
+  buildInputs = [ gst_all_1.gstreamer gtk3 libhandy ];
+
+  installFlags = [ "prefix=$(out)" "DESTDIR=" ];
+
+  meta = with lib; {
+    description = "GTK desktop settings widget for Pop!_OS";
+    maintainers = with maintainers; [ Enzime ];
+    license = licenses.mit;
+    homepage = "https://github.com/pop-os/desktop-widget";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 34cf61bff229..89549bfbb6f5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31236,6 +31236,8 @@ with pkgs;
 
   redshift-plasma-applet = libsForQt5.callPackage ../applications/misc/redshift-plasma-applet { };
 
+  pop-desktop-widget = callPackage ../desktops/gnome/core/pop-desktop-widget { };
+
   latte-dock = libsForQt5.callPackage ../applications/misc/latte-dock { };
 
   gnome-themes-extra = gnome.gnome-themes-extra;
