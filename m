From: "ishan" <ishan365.ia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] wf-shell: init at 0.6.1
Date: Mon, 07 Dec 2020 01:54:40 +0000
Message-ID: <106129.patch.7db42864c6ba@nixpkgs.nixlore.dev>
In-Reply-To: <106129@nixpkgs.nixlore.dev>
References: <106129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106129/commits/7db42864c6ba6e3bc6d27d959c67912f4a6024b5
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
index 000000000000..916c9c95cb1c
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
+    maintainers = with maintainers; [ ishan ];
+    platforms = platforms.linux;
+  };
+}
