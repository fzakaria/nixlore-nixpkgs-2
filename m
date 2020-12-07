From: "ishan" <ishan365.ia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] wayfire: init 0.6.1
Date: Mon, 07 Dec 2020 01:54:38 +0000
Message-ID: <106129.patch.e3d8961e4183@nixpkgs.nixlore.dev>
In-Reply-To: <106129@nixpkgs.nixlore.dev>
References: <106129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106129/commits/e3d8961e41838a67bbbc8e7205376c803557f35e
X-GitHub-Login: ishan9299
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/wayfire/default.nix       | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/applications/window-managers/wayfire/default.nix

diff --git a/pkgs/applications/window-managers/wayfire/default.nix b/pkgs/applications/window-managers/wayfire/default.nix
new file mode 100644
index 000000000000..21f7af1469ff
--- /dev/null
+++ b/pkgs/applications/window-managers/wayfire/default.nix
@@ -0,0 +1,48 @@
+{ stdenv, fetchFromGitHub
+, meson, pkg-config, ninja
+, wayland, wayland-protocols
+, cairo, glm, wlroots
+, libevdev, freetype, libinput
+, pixman, libxkbcommon, libdrm
+, libjpeg, libpng, libav
+, libGL, mesa, wf-config
+, libcap, xcbutilerrors, xcbutilwm, libxml2
+}:
+
+stdenv.mkDerivation rec {
+  pname = "wayfire";
+  version = "ee9c9d708065f6b17df4fa454e6741bed10899d4";
+
+  src = fetchFromGitHub {
+    owner = "WayfireWM";
+    repo = "wayfire";
+    rev = version;
+    sha256 = "sha256-zKaZr/tBTeMUeqgxSLKe+/rW+JGon+MzBzP3mnZh96E=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [ pkg-config meson ninja ];
+  buildInputs = [
+    wayland wayland-protocols
+    cairo glm libav wlroots
+    libevdev freetype libinput
+    pixman libxkbcommon libdrm
+    libjpeg libpng
+    libGL mesa wf-config
+    libcap xcbutilerrors xcbutilwm libxml2
+  ];
+  mesonFlags = [
+    "-Duse_system_wlroots=enabled"
+    "-Duse_system_wfconfig=enabled"
+    "-Dwlroots:logind-provider=systemd"
+    "-Dwlroots:libseat=disabled"
+  ];
+
+  meta = with stdenv.lib; {
+    description = "3D wayland compositor";
+    homepage    = "https://wayfire.org/";
+    license     = licenses.mit;
+    platforms   = platforms.linux;
+    maintainers = with maintainers; [ ishan ];
+  };
+}
