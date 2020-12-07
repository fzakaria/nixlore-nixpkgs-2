From: "ishan" <ishan365.ia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] wcm: init at 0.6.0
Date: Mon, 07 Dec 2020 01:54:39 +0000
Message-ID: <106129.patch.3018da304617@nixpkgs.nixlore.dev>
In-Reply-To: <106129@nixpkgs.nixlore.dev>
References: <106129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106129/commits/3018da30461760d0e6cd19e49c57c9fa4e718f1e
X-GitHub-Login: ishan9299
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/wayfire/wcm/default.nix   | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/applications/window-managers/wayfire/wcm/default.nix

diff --git a/pkgs/applications/window-managers/wayfire/wcm/default.nix b/pkgs/applications/window-managers/wayfire/wcm/default.nix
new file mode 100644
index 000000000000..eec47510395c
--- /dev/null
+++ b/pkgs/applications/window-managers/wayfire/wcm/default.nix
@@ -0,0 +1,43 @@
+{ stdenv, meson, ninja
+, fetchFromGitHub, wayfire
+, wf-shell, pkg-config
+, libevdev, wayland
+, wayland-protocols
+, libxml2, gtk3, glm
+, wf-config
+}:
+
+stdenv.mkDerivation rec {
+  pname = "wcm";
+  version = "5d935e0727ab976c85690669083addc9c21ee298";
+
+  src = fetchFromGitHub {
+    owner = "WayfireWM";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-Nrz/Em80+C8uTUf0+Ny/WLcMKFVRKAzXaeIp3m7NsnU=";
+  };
+
+  nativeBuildInputs = [ meson ninja pkg-config ];
+  buildInputs = [
+    wayfire wf-shell
+    libevdev wayland
+    wayland-protocols
+    libxml2 gtk3 glm
+    wf-config
+  ];
+
+  mesonFlags = [
+    "-Dwf_shell=enabled"
+    "-Dwayfire_config_file_path=~/.config/wayfire.ini"
+    "-Dwf_shell_config_file_path=~/.config/wf-shell.ini"
+  ];
+
+  meta = with stdenv.lib; {
+    description = "Wayfire Config Manager";
+    homepage = https://wayfire.org/;
+    license = licenses.mit;
+    maintainers = with maintainers; [ ishan ];
+    platforms = platforms.linux;
+  };
+}
