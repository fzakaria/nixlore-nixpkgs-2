From: "ishan" <ishan365.ia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] wfshell: init at 0.6.1
Date: Sat, 05 Dec 2020 13:04:24 +0000
Message-ID: <105970.patch.77bb862e0e4b@nixpkgs.nixlore.dev>
In-Reply-To: <105970@nixpkgs.nixlore.dev>
References: <105970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105970/commits/77bb862e0e4b9fcff3c932c554b8dc3c4a456995
X-GitHub-Login: ishan9299
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wayfire/wfshell/default.nix               | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/applications/window-managers/wayfire/wfshell/default.nix

diff --git a/pkgs/applications/window-managers/wayfire/wfshell/default.nix b/pkgs/applications/window-managers/wayfire/wfshell/default.nix
new file mode 100644
index 000000000000..cad0d28e40ea
--- /dev/null
+++ b/pkgs/applications/window-managers/wayfire/wfshell/default.nix
@@ -0,0 +1,43 @@
+{ stdenv, fetchFromGitHub
+, meson, ninja, pkgconfig
+, wayland, wayland-protocols
+, gtkmm3, wayfire, alsaLib
+, gtk-layer-shell, librsvg
+, libpulseaudio, glm, wf-config
+}:
+
+stdenv.mkDerivation rec {
+  pname = "wf-shell";
+  version = "3fed0524897f297bc4e7c49049c6b4221a2ff417";
+
+  src = fetchFromGitHub {
+    owner = "WayfireWM";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-Ci66TOTyWZZ14VPJz3pvi+mI9EtCPMveDm5NS97l+Y4=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [ meson ninja pkgconfig ];
+  buildInputs = [
+    alsaLib glm gtkmm3
+    gtk-layer-shell
+    libpulseaudio
+    wayland librsvg
+    wayland-protocols
+    wayfire wf-config
+  ];
+
+  mesonFlags = [
+    "-Dpulse=enabled"
+    "-Dwayland-logout=true"
+  ];
+
+  meta = with stdenv.lib; {
+    description = "A GTK3-based panel for wayfire";
+    homepage = https://wayfire.org/;
+    license = licenses.mit;
+    maintainers = with maintainers; [ ishan9299 ];
+    platforms = platforms.linux;
+  };
+}
