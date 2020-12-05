From: "ishan" <ishan365.ia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] wcm: init at 0.6.0
Date: Sat, 05 Dec 2020 13:04:23 +0000
Message-ID: <105970.patch.cf2f29fe0471@nixpkgs.nixlore.dev>
In-Reply-To: <105970@nixpkgs.nixlore.dev>
References: <105970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105970/commits/cf2f29fe047135fbe62e0001991e800ab60a350a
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
index 000000000000..083e6b21042e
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
+    maintainers = with maintainers; [ ishan9299 ];
+    platforms = platforms.linux;
+  };
+}
